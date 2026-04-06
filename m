From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Mon, 06 Apr 2026 13:34:57 +0000
Message-ID: <505715.r4062261940@nixpkgs.nixlore.dev>
In-Reply-To: <505715@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#pullrequestreview-4062261940
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build succeeded on aarch64-darwin with a relaxed sandbox. The sandboxed aarch64-darwin build failed, but it is not required.

https://github.com/user-attachments/assets/4cbd6abc-8eb0-4272-9ec2-6e3fa0252113

error on sandoxed aarch64-darwin
```log
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:487:1: [0m[0;1;36mnote: [0m'_os_trace_with_buffer' has been explicitly marked deprecated here[0m
  487 | _os_trace_with_buffer([0;34mvoid[0m *dso, [0;34mconst[0m [0;34mchar[0m *message, uint8_t type,[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1017:9: [0m[0;1;35mwarning: [0m[1m'os_trace_type_enabled' is deprecated: first deprecated in macOS 10.13 [-Wdeprecated-declarations][0m
 1017 |         os_trace_debug([0;32m"The control is tracking %lu"[0m, self->_mouseTrackingButtonTag);[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:49:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   49 |     [0;34mif[0m (os_trace_type_enabled(_t)) { \[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:351:1: [0m[0;1;36mnote: [0m'os_trace_type_enabled' has been explicitly marked deprecated here[0m
  351 | os_trace_type_enabled(uint8_t type)[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1017:9: [0m[0;1;35mwarning: [0m[1m'_os_trace_with_buffer' is deprecated: first deprecated in macOS 10.13 - use one of the following calls instead: os_log_info, os_log_debug, os_log_error, os_log_fault [-Wdeprecated-declarations][0m
 1017 |         os_trace_debug([0;32m"The control is tracking %lu"[0m, self->_mouseTrackingButtonTag);[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:78:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   78 |         _os_trace_with_buffer(&__dso_handle, __f, _t, tb, tz, _p);\[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:487:1: [0m[0;1;36mnote: [0m'_os_trace_with_buffer' has been explicitly marked deprecated here[0m
  487 | _os_trace_with_buffer([0;34mvoid[0m *dso, [0;34mconst[0m [0;34mchar[0m *message, uint8_t type,[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1047:17: [0m[0;1;35mwarning: [0m[1m'os_trace_type_enabled' is deprecated: first deprecated in macOS 10.13 [-Wdeprecated-declarations][0m
 1047 |                 os_trace_debug([0;32m"Valid and accepted shortcut"[0m);[0m
      | [0;1;32m                ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:49:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   49 |     [0;34mif[0m (os_trace_type_enabled(_t)) { \[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:351:1: [0m[0;1;36mnote: [0m'os_trace_type_enabled' has been explicitly marked deprecated here[0m
  351 | os_trace_type_enabled(uint8_t type)[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1047:17: [0m[0;1;35mwarning: [0m[1m'_os_trace_with_buffer' is deprecated: first deprecated in macOS 10.13 - use one of the following calls instead: os_log_info, os_log_debug, os_log_error, os_log_fault [-Wdeprecated-declarations][0m
 1047 |                 os_trace_debug([0;32m"Valid and accepted shortcut"[0m);[0m
      | [0;1;32m                ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:78:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   78 |         _os_trace_with_buffer(&__dso_handle, __f, _t, tb, tz, _p);\[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:487:1: [0m[0;1;36mnote: [0m'_os_trace_with_buffer' has been explicitly marked deprecated here[0m
  487 | _os_trace_with_buffer([0;34mvoid[0m *dso, [0;34mconst[0m [0;34mchar[0m *message, uint8_t type,[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1052:17: [0m[0;1;35mwarning: [0m[1m'os_trace_type_enabled' is deprecated: first deprecated in macOS 10.13 [-Wdeprecated-declarations][0m
 1052 |                 os_trace_debug([0;32m"Delegate rejected"[0m);[0m
      | [0;1;32m                ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:49:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   49 |     [0;34mif[0m (os_trace_type_enabled(_t)) { \[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:351:1: [0m[0;1;36mnote: [0m'os_trace_type_enabled' has been explicitly marked deprecated here[0m
  351 | os_trace_type_enabled(uint8_t type)[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1052:17: [0m[0;1;35mwarning: [0m[1m'_os_trace_with_buffer' is deprecated: first deprecated in macOS 10.13 - use one of the following calls instead: os_log_info, os_log_debug, os_log_error, os_log_fault [-Wdeprecated-declarations][0m
 1052 |                 os_trace_debug([0;32m"Delegate rejected"[0m);[0m
      | [0;1;32m                ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:78:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   78 |         _os_trace_with_buffer(&__dso_handle, __f, _t, tb, tz, _p);\[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:487:1: [0m[0;1;36mnote: [0m'_os_trace_with_buffer' has been explicitly marked deprecated here[0m
  487 | _os_trace_with_buffer([0;34mvoid[0m *dso, [0;34mconst[0m [0;34mchar[0m *message, uint8_t type,[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1058:13: [0m[0;1;35mwarning: [0m[1m'os_trace_type_enabled' is deprecated: first deprecated in macOS 10.13 [-Wdeprecated-declarations][0m
 1058 |             os_trace_debug([0;32m"Modifier flags %lu rejected"[0m, aShortcut.modifierFlags);[0m
      | [0;1;32m            ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:49:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   49 |     [0;34mif[0m (os_trace_type_enabled(_t)) { \[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:351:1: [0m[0;1;36mnote: [0m'os_trace_type_enabled' has been explicitly marked deprecated here[0m
  351 | os_trace_type_enabled(uint8_t type)[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1058:13: [0m[0;1;35mwarning: [0m[1m'_os_trace_with_buffer' is deprecated: first deprecated in macOS 10.13 - use one of the following calls instead: os_log_info, os_log_debug, os_log_error, os_log_fault [-Wdeprecated-declarations][0m
 1058 |             os_trace_debug([0;32m"Modifier flags %lu rejected"[0m, aShortcut.modifierFlags);[0m
      | [0;1;32m            ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:78:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   78 |         _os_trace_with_buffer(&__dso_handle, __f, _t, tb, tz, _p);\[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:487:1: [0m[0;1;36mnote: [0m'_os_trace_with_buffer' has been explicitly marked deprecated here[0m
  487 | _os_trace_with_buffer([0;34mvoid[0m *dso, [0;34mconst[0m [0;34mchar[0m *message, uint8_t type,[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1510:60: [0m[0;1;35mwarning: [0m[1m'NSControlTintDidChangeNotification' is deprecated: first deprecated in macOS 11.0 - Changes to the accent color can be manually observed by implementing -viewDidChangeEffectiveAppearance in a NSView subclass, or by Key-Value Observing the -effectiveAppearance property on NSApplication. Views are automatically redisplayed when the accent color changes. [-Wdeprecated-declarations][0m
 1510 |                                                       name:NSControlTintDidChangeNotification[0m
      | [0;1;32m                                                           ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h:359:34: [0m[0;1;36mnote: [0m'NSControlTintDidChangeNotification' has been explicitly marked deprecated here[0m
  359 | APPKIT_EXTERN NSNotificationName NSControlTintDidChangeNotification API_DEPRECATED([0;32m"Changes to the accent color can be manually observed by implementing -viewDidChangeEffectiveAppearance in a NSView subclass, or by Key-Value Observing the -effectiveAppearance property on NSApplication. Views are automatically redisplayed when the accent color changes."[0m, macos([0;32m10.0[0m, [0;32m11.0[0m));[0m
      | [0;1;32m                                 ^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1525:57: [0m[0;1;35mwarning: [0m[1m'NSControlTintDidChangeNotification' is deprecated: first deprecated in macOS 11.0 - Changes to the accent color can be manually observed by implementing -viewDidChangeEffectiveAppearance in a NSView subclass, or by Key-Value Observing the -effectiveAppearance property on NSApplication. Views are automatically redisplayed when the accent color changes. [-Wdeprecated-declarations][0m
 1525 |                                                    name:NSControlTintDidChangeNotification[0m
      | [0;1;32m                                                        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h:359:34: [0m[0;1;36mnote: [0m'NSControlTintDidChangeNotification' has been explicitly marked deprecated here[0m
  359 | APPKIT_EXTERN NSNotificationName NSControlTintDidChangeNotification API_DEPRECATED([0;32m"Changes to the accent color can be manually observed by implementing -viewDidChangeEffectiveAppearance in a NSView subclass, or by Key-Value Observing the -effectiveAppearance property on NSApplication. Views are automatically redisplayed when the accent color changes."[0m, macos([0;32m10.0[0m, [0;32m11.0[0m));[0m
      | [0;1;32m                                 ^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1735:17: [0m[0;1;35mwarning: [0m[1m'os_trace_type_enabled' is deprecated: first deprecated in macOS 10.13 [-Wdeprecated-declarations][0m
 1735 |                 os_trace_debug([0;32m"Invalid key code"[0m);[0m
      | [0;1;32m                ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:49:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   49 |     [0;34mif[0m (os_trace_type_enabled(_t)) { \[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:351:1: [0m[0;1;36mnote: [0m'os_trace_type_enabled' has been explicitly marked deprecated here[0m
  351 | os_trace_type_enabled(uint8_t type)[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1735:17: [0m[0;1;35mwarning: [0m[1m'_os_trace_with_buffer' is deprecated: first deprecated in macOS 10.13 - use one of the following calls instead: os_log_info, os_log_debug, os_log_error, os_log_fault [-Wdeprecated-declarations][0m
 1735 |                 os_trace_debug([0;32m"Invalid key code"[0m);[0m
      | [0;1;32m                ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:78:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   78 |         _os_trace_with_buffer(&__dso_handle, __f, _t, tb, tz, _p);\[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:487:1: [0m[0;1;36mnote: [0m'_os_trace_with_buffer' has been explicitly marked deprecated here[0m
  487 | _os_trace_with_buffer([0;34mvoid[0m *dso, [0;34mconst[0m [0;34mchar[0m *message, uint8_t type,[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1742:17: [0m[0;1;35mwarning: [0m[1m'os_trace_type_enabled' is deprecated: first deprecated in macOS 10.13 [-Wdeprecated-declarations][0m
 1742 |                 os_trace_debug([0;32m"Cancel via Esc"[0m);[0m
      | [0;1;32m                ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:49:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   49 |     [0;34mif[0m (os_trace_type_enabled(_t)) { \[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:351:1: [0m[0;1;36mnote: [0m'os_trace_type_enabled' has been explicitly marked deprecated here[0m
  351 | os_trace_type_enabled(uint8_t type)[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1742:17: [0m[0;1;35mwarning: [0m[1m'_os_trace_with_buffer' is deprecated: first deprecated in macOS 10.13 - use one of the following calls instead: os_log_info, os_log_debug, os_log_error, os_log_fault [-Wdeprecated-declarations][0m
 1742 |                 os_trace_debug([0;32m"Cancel via Esc"[0m);[0m
      | [0;1;32m                ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:78:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   78 |         _os_trace_with_buffer(&__dso_handle, __f, _t, tb, tz, _p);\[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:487:1: [0m[0;1;36mnote: [0m'_os_trace_with_buffer' has been explicitly marked deprecated here[0m
  487 | _os_trace_with_buffer([0;34mvoid[0m *dso, [0;34mconst[0m [0;34mchar[0m *message, uint8_t type,[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1750:17: [0m[0;1;35mwarning: [0m[1m'os_trace_type_enabled' is deprecated: first deprecated in macOS 10.13 [-Wdeprecated-declarations][0m
 1750 |                 os_trace_debug([0;32m"Clear via Delete"[0m);[0m
      | [0;1;32m                ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:49:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   49 |     [0;34mif[0m (os_trace_type_enabled(_t)) { \[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:351:1: [0m[0;1;36mnote: [0m'os_trace_type_enabled' has been explicitly marked deprecated here[0m
  351 | os_trace_type_enabled(uint8_t type)[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1750:17: [0m[0;1;35mwarning: [0m[1m'_os_trace_with_buffer' is deprecated: first deprecated in macOS 10.13 - use one of the following calls instead: os_log_info, os_log_debug, os_log_error, os_log_fault [-Wdeprecated-declarations][0m
 1750 |                 os_trace_debug([0;32m"Clear via Delete"[0m);[0m
      | [0;1;32m                ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:78:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   78 |         _os_trace_with_buffer(&__dso_handle, __f, _t, tb, tz, _p);\[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:487:1: [0m[0;1;36mnote: [0m'_os_trace_with_buffer' has been explicitly marked deprecated here[0m
  487 | _os_trace_with_buffer([0;34mvoid[0m *dso, [0;34mconst[0m [0;34mchar[0m *message, uint8_t type,[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1771:13: [0m[0;1;35mwarning: [0m[1m'os_trace_type_enabled' is deprecated: first deprecated in macOS 10.13 [-Wdeprecated-declarations][0m
 1771 |             os_trace_debug([0;32m"Begin recording via Space"[0m);[0m
      | [0;1;32m            ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:49:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   49 |     [0;34mif[0m (os_trace_type_enabled(_t)) { \[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:351:1: [0m[0;1;36mnote: [0m'os_trace_type_enabled' has been explicitly marked deprecated here[0m
  351 | os_trace_type_enabled(uint8_t type)[0m
      | [0;1;32m^
[0m[1m/nix/var/nix/builds/nix-22037-1857901183/source/build/SR_src/SRRecorderControl.m:1771:13: [0m[0;1;35mwarning: [0m[1m'_os_trace_with_buffer' is deprecated: first deprecated in macOS 10.13 - use one of the following calls instead: os_log_info, os_log_debug, os_log_error, os_log_fault [-Wdeprecated-declarations][0m
 1771 |             os_trace_debug([0;32m"Begin recording via Space"[0m);[0m
      | [0;1;32m            ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:273:9: [0m[0;1;36mnote: [0mexpanded from macro 'os_trace_debug'[0m
  273 |         OS_TRACE_CALL(OS_TRACE_TYPE_DEBUG, NULL, format, ##__VA_ARGS__)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:78:9: [0m[0;1;36mnote: [0mexpanded from macro 'OS_TRACE_CALL'[0m
   78 |         _os_trace_with_buffer(&__dso_handle, __f, _t, tb, tz, _p);\[0m
      | [0;1;32m        ^
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/os/trace.h:487:1: [0m[0;1;36mnote: [0m'_os_trace_with_buffer' has been explicitly marked deprecated here[0m
  487 | _os_trace_with_buffer([0;34mvoid[0m *dso, [0;34mconst[0m [0;34mchar[0m *message, uint8_t type,[0m
      | [0;1;32m^
[0m31 warnings generated.
runPhase: === Building LetsMove ===
[1m/nix/store/s3jhld6jac5d1mcdwvzcak620bk39nm9-source/PFMoveApplication.m:144:25: [0m[0;1;35mwarning: [0m[1m'NSSmallControlSize' is deprecated: first deprecated in macOS 10.12 [-Wdeprecated-declarations][0m
  144 |                         [cell setControlSize:NSSmallControlSize];[0m
      | [0;1;32m                                             ^~~~~~~~~~~~~~~~~~
[0m      | [0;32m                                             NSControlSizeSmall
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h:356:28: [0m[0;1;36mnote: [0m'NSSmallControlSize' has been explicitly marked deprecated here[0m
  356 | [0;34mstatic[0m [0;34mconst[0m NSControlSize NSSmallControlSize API_DEPRECATED_WITH_REPLACEMENT([0;32m"NSControlSizeSmall"[0m, macos([0;32m10.0[0m,[0;32m10.12[0m)) = NSControlSizeSmall;[0m
      | [0;1;32m                           ^
[0m[1m/nix/store/s3jhld6jac5d1mcdwvzcak620bk39nm9-source/PFMoveApplication.m:218:48: [0m[0;1;35mwarning: [0m[1m'NSOnState' is deprecated: first deprecated in macOS 10.14 [-Wdeprecated-declarations][0m
  218 |         [0;34melse[0m [0;34mif[0m ([[alert suppressionButton] state] == NSOnState) {[0m
      | [0;1;32m                                                      ^~~~~~~~~
[0m      | [0;32m                                                      NSControlStateValueOn
[0m[1m/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h:353:34: [0m[0;1;36mnote: [0m'NSOnState' has been explicitly marked deprecated here[0m
  353 | [0;34mstatic[0m [0;34mconst[0m NSControlStateValue NSOnState API_DEPRECATED_WITH_REPLACEMENT([0;32m"NSControlStateValueOn"[0m, macos([0;32m10.0[0m,[0;32m10.14[0m)) = NSControlStateValueOn;[0m
      | [0;1;32m                                 ^
[0m2 warnings generated.
runPhase: === Building Sparkle (stub) ===
Warning: supplying the --target arm64-apple-macosx14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
ld: warning: passed two min versions (14.0, 14.0) for platform macOS. Using 14.0.
runPhase: === Building AppCenter (stub) ===
Warning: supplying the --target arm64-apple-macosx14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
ld: warning: passed two min versions (14.0, 14.0) for platform macOS. Using 14.0.
runPhase: === Building AppCenterCrashes (stub) ===
Warning: supplying the --target arm64-apple-macosx14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
ld: warning: passed two min versions (14.0, 14.0) for platform macOS. Using 14.0.
runPhase: === Compiling AppCenterApplication ===
[0;1;31merror: [0m[1munable to open output file '/homeless-shelter/.cache/clang/ModuleCache/30REXNJRCG5M3/Cocoa-2ZF2BKSRCTUO6.pcm': 'No such file or directory'[0m
[1m/nix/store/sj0w5f2hzw31saki78b4ax0xff4x1av7-AppCenterApplication.m:1:9: [0m[0;1;31mfatal error: [0m[1mcould not build module 'Cocoa'[0m
    1 | #import <Cocoa/Cocoa.h>[0m
      | [0;1;32m ~~~~~~~^
[0m2 errors generated.
```

Reviewed-by: yzx9 <yzx9@users.noreply.github.com>
