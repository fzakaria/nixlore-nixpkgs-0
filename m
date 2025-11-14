From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ayugram-desktop
Date: Fri, 14 Nov 2025 04:54:10 +0000
Message-ID: <461460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461460
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

buid it

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313136483

### Relevant log output
```console
ayugram-desktop-unwrapped> [144/1630] Building CXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/global_shortcuts_generic.cpp.o
ayugram-desktop-unwrapped> /build/source/Telegram/lib_base/base/global_shortcuts_generic.cpp: In function 'void base::{anonymous}::ScheduleForAll(base::GlobalShortcutKeyGeneric, bool)':
ayugram-desktop-unwrapped> /build/source/Telegram/lib_base/base/global_shortcuts_generic.cpp:52:25: warning: loop variable 'manager' creates a copy from type 'const gsl::not_null<base::GlobalShortcutManagerGeneric*>' [-Wrange-loop-construct]
ayugram-desktop-unwrapped>    52 |         for (const auto manager : Managers) {
ayugram-desktop-unwrapped>       |                         ^~~~~~~
ayugram-desktop-unwrapped> /build/source/Telegram/lib_base/base/global_shortcuts_generic.cpp:52:25: note: use reference type to prevent copying
ayugram-desktop-unwrapped>    52 |         for (const auto manager : Managers) {
ayugram-desktop-unwrapped>       |                         ^~~~~~~
ayugram-desktop-unwrapped>       |                         &
ayugram-desktop-unwrapped> [145/1630] Building CXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/parse_helper.cpp.o
ayugram-desktop-unwrapped> [146/1630] Building CXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/linux/base_url_scheme_linux.cpp.o
ayugram-desktop-unwrapped> FAILED: [code=1] Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/linux/base_url_scheme_linux.cpp.o
ayugram-desktop-unwrapped> /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/g++ -DGI_INLINE -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_56 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_56 -DKCOREADDONS_LIB -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_DEPRECATED_WARNINGS_SINCE=0x051500 -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_CAST_FROM_BYTEARRAY -DQT_NO_DEBUG -DQT_NO_KEYWORDS -DQT_OPENGLWIDGETS_LIB -DQT_OPENGL_LIB -DQT_QMLINTEGRATION_LIB -DQT_QMLMETA_LIB -DQT_QMLMODELS_LIB -DQT_QMLWORKERSCRIPT_LIB -DQT_QML_LIB -DQT_QUICKWIDGETS_LIB -DQT_QUICK_LIB -DQT_SVG_LIB -DQT_WAYLANDCOMPOSITOR_LIB -DQT_WIDGETS_LIB -DXXH_EXPORT -I/build/source/Telegram/lib_base -I/build/source/Telegram/lib_rpl -I/build/source/Telegram/lib_crl -I/build/source/cmake/external/glib/cppgir -I/build/source/cmake/external/glib/cppgir/gi -I/build/source/cmake/external/glib/cppgir/override -I/build/source/cmake/external/glib/cppgir/expected-lite/include -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtCore -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/mkspecs/linux-g++ -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtCore/6.10.0 -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtCore/6.10.0/QtCore -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtGui -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtGui/6.10.0 -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtGui/6.10.0/QtGui -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtWidgets -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtWidgets/6.10.0 -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtWidgets/6.10.0/QtWidgets -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtNetwork -isystem /nix/store/vshckl907q071w76lm8sm71391fiankf-qtsvg-6.10.0/include/QtSvg -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtOpenGL -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtOpenGLWidgets -isystem /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtDBus -isystem /nix/store/f824lrvxx4djv6k78fwqb0faiwknrmj0-qtdeclarative-6.10.0/include/QtQuick -isystem /nix/store/f824lrvxx4djv6k78fwqb0faiwknrmj0-qtdeclarative-6.10.0/include/QtQml -isystem /nix/store/f824lrvxx4djv6k78fwqb0faiwknrmj0-qtdeclarative-6.10.0/include/QtQmlIntegration -isystem /nix/store/f824lrvxx4djv6k78fwqb0faiwknrmj0-qtdeclarative-6.10.0/include/QtQmlMeta -isystem /nix/store/f824lrvxx4djv6k78fwqb0faiwknrmj0-qtdeclarative-6.10.0/include/QtQmlModels -isystem /nix/store/f824lrvxx4djv6k78fwqb0faiwknrmj0-qtdeclarative-6.10.0/include/QtQmlWorkerScript -isystem /nix/store/f824lrvxx4djv6k78fwqb0faiwknrmj0-qtdeclarative-6.10.0/include/QtQuickWidgets -isystem /nix/store/s4n3pjxf4vcvfpgi6h90959wlzja87jj-qtwayland-6.10.0/include/QtWaylandCompositor -isystem /nix/store/na7gjzlrda0gbmj37md0wbffsprzbg8j-tl-expected-1.1.0/share -isystem /nix/store/s1dxc2h8l81lg4s5azg91ym4vly8cxlm-kcoreaddons-6.19.0-dev/include/KF6/KCoreAddons -isystem /build/source/build/Telegram/lib_base/gen -isystem /build/source/build/gen -isystem /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/include/gio-unix-2.0 -isystem /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/include/glib-2.0 -isystem /nix/store/knb190fxibhkskgnrabrd0rs3xg55l8f-glib-2.86.1/lib/glib-2.0/include -O3 -DNDEBUG -std=gnu++20 -fPIC -fno-strict-aliasing -pipe -Wall -Wextra -Wno-unused-parameter -Wno-switch -Wno-maybe-uninitialized -Wno-missing-field-initializers -Wno-sign-compare -Wno-deprecated -Wno-deprecated-declarations -Winvalid-pch -include /build/source/build/Telegram/lib_base/CMakeFiles/lib_base.dir/cmake_pch.hxx -MD -MT Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/linux/base_url_scheme_linux.cpp.o -MF Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/linux/base_url_scheme_linux.cpp.o.d -o Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/linux/base_url_scheme_linux.cpp.o -c /build/source/Telegram/lib_base/base/platform/linux/base_url_scheme_linux.cpp
ayugram-desktop-unwrapped> /build/source/Telegram/lib_base/base/platform/linux/base_url_scheme_linux.cpp: In function 'void base::Platform::RegisterUrlScheme(const UrlSchemeDescriptor&)':
ayugram-desktop-unwrapped> /build/source/Telegram/lib_base/base/platform/linux/base_url_scheme_linux.cpp:120:45: error: 'gi::repository::Gio::DesktopAppInfo' has not been declared
ayugram-desktop-unwrapped>   120 |                 Gio::AppInfo appInfo = Gio::DesktopAppInfo::new_(appId + ".desktop");
ayugram-desktop-unwrapped>       |                                             ^~~~~~~~~~~~~~
ayugram-desktop-unwrapped> [147/1630] Building CXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/power_save_blocker.cpp.o
ayugram-desktop-unwrapped> [148/1630] Building CXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/random.cpp.o
ayugram-desktop-unwrapped> [149/1630] Building CXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/options.cpp.o
ayugram-desktop-unwrapped> [150/1630] Building CXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/qthelp_url.cpp.o
ayugram-desktop-unwrapped> [151/1630] Building CXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/linux/base_power_save_blocker_linux.cpp.o
ayugram-desktop-unwrapped> In file included from /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/string:42,
ayugram-desktop-unwrapped>                  from /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/bits/locale_classes.h:40,
ayugram-desktop-unwrapped>                  from /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/bits/ios_base.h:41,
ayugram-desktop-unwrapped>                  from /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/streambuf:43,
ayugram-desktop-unwrapped>                  from /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/bits/streambuf_iterator.h:35,
ayugram-desktop-unwrapped>                  from /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/iterator:66,
ayugram-desktop-unwrapped>                  from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtCore/qcontainertools_impl.h:20,
ayugram-desktop-unwrapped>                  from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtCore/qarraydataops.h:9,
ayugram-desktop-unwrapped>                  from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtCore/qarraydatapointer.h:7,
ayugram-desktop-unwrapped>                  from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtCore/qbytearray.h:12,
ayugram-desktop-unwrapped>                  from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtCore/QByteArray:1,
ayugram-desktop-unwrapped>                  from /build/source/Telegram/lib_base/base/base_pch.h:8,
ayugram-desktop-unwrapped>                  from /build/source/build/Telegram/lib_base/CMakeFiles/lib_base.dir/cmake_pch.hxx:5,
ayugram-desktop-unwrapped>                  from <command-line>:
ayugram-desktop-unwrapped> In static member function 'static constexpr std::char_traits<char>::char_type* std::char_traits<char>::copy(char_type*, const char_type*, std::size_t)',
ayugram-desktop-unwrapped>     inlined from 'constexpr std::__cxx11::basic_string<_CharT, _Traits, _Alloc>::basic_string(std::__cxx11::basic_string<_CharT, _Traits, _Alloc>&&) [with _CharT = char; _Traits = std::char_traits<char>; _Alloc = std::allocator<char>]' at /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/bits/basic_string.h:688:23,
ayugram-desktop-unwrapped>     inlined from 'constexpr std::__cxx11::basic_string<_CharT, _Traits, _Allocator> std::operator+(const _CharT*, __cxx11::basic_string<_CharT, _Traits, _Allocator>&&) [with _CharT = char; _Traits = char_traits<char>; _Alloc = allocator<char>]' at /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/bits/basic_string.h:3721:46,
ayugram-desktop-unwrapped>     inlined from 'base::Platform::{anonymous}::PortalInhibit::PortalInhibit(uint, const QString&)::<lambda(gi::repository::GObject::Object, gi::repository::Gio::AsyncResult)>' at /build/source/Telegram/lib_base/base/platform/linux/base_power_save_blocker_linux.cpp:98:32:
ayugram-desktop-unwrapped> /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/bits/char_traits.h:427:56: warning: 'void* __builtin_memcpy(void*, const void*, long unsigned int)' forming offset [32, 56] is out of the bounds [0, 32] of object '<anonymous>' with type 'std::__cxx11::basic_string<char>' [-Warray-bounds=]
ayugram-desktop-unwrapped>   427 |         return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
ayugram-desktop-unwrapped>       |                                        ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~
ayugram-desktop-unwrapped> /build/source/Telegram/lib_base/base/platform/linux/base_power_save_blocker_linux.cpp: In function 'base::Platform::{anonymous}::PortalInhibit::PortalInhibit(uint, const QString&)::<lambda(gi::repository::GObject::Object, gi::repository::Gio::AsyncResult)>':
ayugram-desktop-unwrapped> /build/source/Telegram/lib_base/base/platform/linux/base_power_save_blocker_linux.cpp:98:74: note: '<anonymous>' declared here
ayugram-desktop-unwrapped>    98 |                                                 + std::string("/request/")
ayugram-desktop-unwrapped>       |                                                                          ^
ayugram-desktop-unwrapped> [152/1630] Building CXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/network_reachability.cpp.o
ayugram-desktop-unwrapped> [153/1630] Building CXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/linux/base_system_media_controls_linux.cpp.o
ayugram-desktop-unwrapped> ninja: build stopped: subcommand failed.
```
### Additional context

Hydra seem to have differet lines with error

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251111.9da7f1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/qweered/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/qweered/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/qweered/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/qweered/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yqsdfnfk19s82cf3dg2j3a2ys9x8rfm1-lix-2.94.0-pre-20251018_6e2edbff930d/share`
 - nixpkgs: `/nix/store/cjjpqrp9xy44j5fjh3mygyxy3i7mslj2-source`

### Notify maintainers

@kaeeraa @s0me1newithhand7s

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461460
