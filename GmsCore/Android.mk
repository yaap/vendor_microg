# SPDX-License-Identifier: Apache-2.0

LOCAL_PATH := $(call my-dir)

ifneq ($(TARGET_BUILD_GAPPS),true)

ifeq ($(TARGET_ARCH),arm64)
GMSCORE_ARM64_LIBS := \
    libc++_shared.so \
    libconscrypt_gmscore_jni.so \
    libcronet.102.0.5005.125.so \
    libimage_processing_util_jni.so \
    libmapbox-gl.so \
    libopencv_java4.so

define install-gmscore-arm64-library
include $(CLEAR_VARS)
LOCAL_MODULE := GmsCore_jni_$(basename $(1))
LOCAL_MODULE_CLASS := ETC
LOCAL_PRODUCT_MODULE := true
LOCAL_MODULE_PATH := $(TARGET_OUT_PRODUCT_APPS_PRIVILEGED)/GmsCore/lib/arm64
LOCAL_MODULE_STEM := $(1)
LOCAL_PREBUILT_MODULE_FILE := $(call intermediates-dir-for,ETC,GmsCore_jni_$(basename $(1)))/signed_apk/$(1)
$$(LOCAL_PREBUILT_MODULE_FILE): $(LOCAL_PATH)/GmsCore.apk
	$$(hide) mkdir -p $$(dir $$@)
	$$(hide) unzip -p $$< lib/arm64-v8a/$(1) > $$@.tmp
	$$(hide) mv -f $$@.tmp $$@
include $(BUILD_PREBUILT)
endef
$(foreach lib,$(GMSCORE_ARM64_LIBS),$(eval $(call install-gmscore-arm64-library,$(lib))))
endif

include $(CLEAR_VARS)
LOCAL_MODULE := GmsCore_arm64_libraries
ifeq ($(TARGET_ARCH),arm64)
LOCAL_REQUIRED_MODULES := $(addprefix GmsCore_jni_,$(basename $(GMSCORE_ARM64_LIBS)))
endif
include $(BUILD_PHONY_PACKAGE)

endif
