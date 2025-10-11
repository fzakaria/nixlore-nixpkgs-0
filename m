From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tremotesf
Date: Sat, 11 Oct 2025 21:19:49 +0000
Message-ID: <451135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451135
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build 'github:nixos/nixpkgs/357b20be9d21add386065c0dabd007c187dc8f43#tremotesf'`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309532059

### Relevant log output

```console
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/gnr39kw9y7bp07mb60vywgf0phjlmjhc-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/doc/tremotesf -DCMAKE_INSTALL_INFODIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/1imxlklfysvnwvr7lzzscvmylfi1lxpi-qttools-6.9.2 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/1imxlklfysvnwvr7lzzscvmylfi1lxpi-qttools-6.9.2 -DKDE_INSTALL_EXECROOTDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2 -DKDE_INSTALL_BINDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/bin -DKDE_INSTALL_SBINDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/sbin -DKDE_INSTALL_LIBDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share -DKDE_INSTALL_DATADIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/metainfo -DKDE_INSTALL_QTQCHDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/man -DKDE_INSTALL_INFODIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/etc -DKDE_INSTALL_CONFDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/p97r5vb5v9fkrjwklarqasy9jbhwz4dd-tremotesf-2.8.2/share/systemd/user
-- The CXX compiler identification is GNU 14.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found Gettext: /nix/store/vxhqq9paalnry3qaxlfhiqda9886akd3-gettext-0.25.1/bin/msgmerge (found suitable version "0.25.1", minimum required is "0.21")
-- Found OpenGL: /nix/store/mgppy9n5qcj0i8g5n4zk0a2mdvnhgcf7-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/3x5m49ikw6fa5ymrvi4x1l2vipv7y38g-vulkan-headers-1.4.321.0/include
-- Found PkgConfig: /nix/store/k9s1w95rqfr14lb5xms1lwzrq1yiinzz-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'libpsl >= 0.21.2'
--   Found libpsl, version 0.21.5
-- Found X11: /nix/store/gd1i6p712i3mbniq9ynmqzzx8l21h5qq-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/nhn2bjwsbjgj5m0qd0py9fzz13q7yjzz-libx11-1.8.12/lib/libX11.so;/nix/store/3gpdyj3b41i1n8sf6x7ldalv03xb01d8-libxext-1.3.6/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/nhn2bjwsbjgj5m0qd0py9fzz13q7yjzz-libx11-1.8.12/lib/libX11.so;/nix/store/3gpdyj3b41i1n8sf6x7ldalv03xb01d8-libxext-1.3.6/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Performing Test TREMOTESF_COMPILER_SUPPORTS_FHARDENED
-- Performing Test TREMOTESF_COMPILER_SUPPORTS_FHARDENED - Success
-- Configuring done (7.9s)
-- Generating done (0.2s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    KDE_INSTALL_APPDIR
    KDE_INSTALL_AUTOSTARTDIR
    KDE_INSTALL_BINDIR
    KDE_INSTALL_CMAKEPACKAGEDIR
    KDE_INSTALL_CONFDIR
    KDE_INSTALL_DATADIR
    KDE_INSTALL_DATAROOTDIR
    KDE_INSTALL_DBUSDIR
    KDE_INSTALL_DBUSINTERFACEDIR
    KDE_INSTALL_DBUSSERVICEDIR
    KDE_INSTALL_DBUSSYSTEMSERVICEDIR
    KDE_INSTALL_DESKTOPDIR
    KDE_INSTALL_DOCBUNDLEDIR
    KDE_INSTALL_EXECROOTDIR
    KDE_INSTALL_ICONDIR
    KDE_INSTALL_INCLUDEDIR
    KDE_INSTALL_INFODIR
    KDE_INSTALL_KAPPTEMPLATESDIR
    KDE_INSTALL_KCFGDIR
    KDE_INSTALL_KCONFUPDATEDIR
    KDE_INSTALL_KFILETEMPLATESDIR
    KDE_INSTALL_KNOTIFYRCDIR
    KDE_INSTALL_KXMLGUIDIR
    KDE_INSTALL_LIBDIR
    KDE_INSTALL_LIBEXECDIR
    KDE_INSTALL_LOCALEDIR
    KDE_INSTALL_LOCALSTATEDIR
    KDE_INSTALL_LOGGINGCATEGORIESDIR
    KDE_INSTALL_MANDIR
    KDE_INSTALL_METAINFODIR
    KDE_INSTALL_MIMEDIR
    KDE_INSTALL_PLUGINDIR
    KDE_INSTALL_QCHDIR
    KDE_INSTALL_QMLDIR
    KDE_INSTALL_QTPLUGINDIR
    KDE_INSTALL_QTQCHDIR
    KDE_INSTALL_SBINDIR
    KDE_INSTALL_SHAREDSTATEDIR
    KDE_INSTALL_SOUNDDIR
    KDE_INSTALL_SYSCONFDIR
    KDE_INSTALL_SYSTEMDUNITDIR
    KDE_INSTALL_SYSTEMDUSERUNITDIR
    KDE_INSTALL_TEMPLATEDIR
    KDE_INSTALL_WALLPAPERDIR

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash
[  1%] [1m[34mGenerating org.equeim.Tremotesf.desktop[0m
[  1%] Built target tremotesf_objects_autogen_timestamp_deps
[  1%] [1m[34mGenerating org.equeim.Tremotesf.appdata.xml[0m
[  2%] [1m[34mGenerating es.qm[0m
[  3%] [1m[34mGenerating en.qm[0m
[  4%] [1m[34mGenerating de.qm[0m
[  4%] [1m[34mGenerating es_ES.qm[0m
[  5%] [1m[34mGenerating fr.qm[0m
[  6%] [1m[34mGenerating pl.qm[0m
[  7%] [1m[34mGenerating it_IT.qm[0m
[  7%] [1m[34mGenerating ru.qm[0m
[  8%] [1m[34mGenerating tr.qm[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[  9%] [1m[34mGenerating nl.qm[0m
[ 10%] [1m[34mGenerating nl_BE.qm[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 11%] [1m[34mGenerating zh_CN.qm[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switchedDetected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/translations/es.qm'...
 to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 274 translation(s) (274 finished and 0 unfinished)
    Ignored 100 untranslated source text(s)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/translations/en.qm'...
    Generated 389 translation(s) (389 finished and 0 unfinished)
[ 11%] Built target appdata
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switchedDetected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
 to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/translations/it_IT.qm'...
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switchedRemoved plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 343 translation(s) (343 finished and 0 unfinished)
    Ignored 46 untranslated source text(s)
 to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/translations/ru.qm'...
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 389 translation(s) (389 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 11%] Built target desktop_file
[ 12%] [1m[34mAutomatic MOC for target tremotesf_objects[0m
Updating '/build/source/build/translations/es_ES.qm'...
Updating '/build/source/build/translations/pl.qm'...
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 342 translation(s) (342 finished and 0 unfinished)
    Ignored 47 untranslated source text(s)
Updating '/build/source/build/translations/de.qm'...
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 371 translation(s) (371 finished and 0 unfinished)
    Ignored 18 untranslated source text(s)
    Generated 371 translation(s) (371 finished and 0 unfinished)
    Ignored 18 untranslated source text(s)
Updating '/build/source/build/translations/nl.qm'...
Updating '/build/source/build/translations/tr.qm'...
    Generated 281 translation(s) (281 finished and 0 unfinished)
    Ignored 93 untranslated source text(s)
Updating '/build/source/build/translations/fr.qm'...
Updating '/build/source/build/translations/nl_BE.qm'...
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 342 translation(s) (342 finished and 0 unfinished)
    Ignored 47 untranslated source text(s)
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 389 translation(s) (389 finished and 0 unfinished)
    Generated 281 translation(s) (281 finished and 0 unfinished)
    Ignored 93 untranslated source text(s)
Updating '/build/source/build/translations/zh_CN.qm'...
    Generated 358 translation(s) (358 finished and 0 unfinished)
    Ignored 31 untranslated source text(s)
[ 12%] Built target translations
[ 12%] Built target tremotesf_objects_autogen
[ 13%] [1m[34mGenerating tremotesf_dbus_generated/ipc/org.freedesktop.Application.cpp, tremotesf_dbus_generated/ipc/org.freedesktop.Application.h[0m
[ 14%] [1m[34mGenerating tremotesf_dbus_generated/ipc/org.freedesktop.Application.adaptor.cpp, tremotesf_dbus_generated/ipc/org.freedesktop.Application.adaptor.h[0m
[ 15%] [1m[34mAutomatic RCC for ../translations/translations.qrc[0m
[ 16%] [1m[34mGenerating tremotesf_dbus_generated/org.freedesktop.Notifications.cpp, tremotesf_dbus_generated/org.freedesktop.Notifications.h[0m
[ 17%] [1m[34mGenerating tremotesf_dbus_generated/org.freedesktop.portal.Notification.cpp, tremotesf_dbus_generated/org.freedesktop.portal.Notification.h[0m
[ 17%] [1m[34mGenerating tremotesf_dbus_generated/org.freedesktop.FileManager1.cpp, tremotesf_dbus_generated/org.freedesktop.FileManager1.h[0m
[ 18%] [1m[34mAutomatic RCC for ../data/icons/status/status.qrc[0m
[ 19%] [1m[34mAutomatic RCC for resources.qrc[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switchedDetected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
 to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 20%] [1m[34mGenerating tremotesf_dbus_generated/moc_org.freedesktop.Notifications.cpp[0m
[ 21%] [1m[34mGenerating tremotesf_dbus_generated/moc_org.freedesktop.FileManager1.cpp[0m
[ 21%] [1m[34mGenerating tremotesf_dbus_generated/moc_org.freedesktop.portal.Notification.cpp[0m
[ 22%] [1m[34mGenerating tremotesf_dbus_generated/ipc/moc_org.freedesktop.Application.adaptor.cpp[0m
[ 23%] [1m[34mGenerating tremotesf_dbus_generated/ipc/moc_org.freedesktop.Application.cpp[0m
[ 23%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/desktoputils.cpp.o[0m
[ 24%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/bencodeparser.cpp.o[0m
[ 25%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_objects_autogen/mocs_compilation.cpp.o[0m
[ 26%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/settings.cpp.o[0m
[ 26%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/coroutines/waitall.cpp.o[0m
[ 26%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/log/formatters.cpp.o[0m
[ 28%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/filemanagerlauncher.cpp.o[0m
[ 30%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/coroutines/scope.cpp.o[0m
[ 31%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/fileutils.cpp.o[0m
[ 33%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/torrentfileparser.cpp.o[0m
[ 33%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/log/demangle.cpp.o[0m
[ 34%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/magnetlinkparser.cpp.o[0m
[ 36%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/formatutils.cpp.o[0m
[ 29%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/coroutines/coroutines.cpp.o[0m
[ 36%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/log/log.cpp.o[0m
[ 36%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/rpc/addressutils.cpp.o[0m
[ 37%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/rpc/mounteddirectoriesutils.cpp.o[0m
[ 38%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/rpc/pathutils.cpp.o[0m
[ 38%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/rpc/peer.cpp.o[0m
[ 39%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/rpc/requestrouter.cpp.o[0m
[ 40%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/rpc/rpc.cpp.o[0m
[ 41%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/rpc/servers.cpp.o[0m
[ 42%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/rpc/serversettings.cpp.o[0m
[ 43%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/rpc/serverstats.cpp.o[0m
[ 43%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/rpc/torrent.cpp.o[0m
[ 44%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/rpc/torrentfile.cpp.o[0m
[ 45%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/rpc/tracker.cpp.o[0m
[ 46%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/startup/commandlineparser.cpp.o[0m
[ 47%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/itemmodels/baseproxymodel.cpp.o[0m
[ 48%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/itemmodels/basetorrentfilesmodel.cpp.o[0m
[ 48%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/itemmodels/stringlistmodel.cpp.o[0m
[ 49%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/itemmodels/torrentfilesmodelentry.cpp.o[0m
[ 50%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/itemmodels/torrentfilesproxymodel.cpp.o[0m
[ 51%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/notificationscontroller.cpp.o[0m
[ 52%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/savewindowstatedispatcher.cpp.o[0m
[ 52%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/aboutdialog.cpp.o[0m
[ 53%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/addtorrent/addtorrentdialog.cpp.o[0m
[ 54%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/addtorrent/addtorrenthelpers.cpp.o[0m
[ 55%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/addtorrent/droppedtorrents.cpp.o[0m
[ 56%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/addtorrent/localtorrentfilesmodel.cpp.o[0m
[ 57%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/connectionsettings/connectionsettingsdialog.cpp.o[0m
[ 57%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/connectionsettings/servereditdialog.cpp.o[0m
[ 58%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/connectionsettings/serversmodel.cpp.o[0m
[ 59%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/alltrackersmodel.cpp.o[0m
[ 60%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/basetorrentsfilterssettingsmodel.cpp.o[0m
[ 61%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/downloaddirectoriesmodel.cpp.o[0m
[ 61%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/editlabelsdialog.cpp.o[0m
[ 62%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/labelsmodel.cpp.o[0m
[ 63%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/mainwindow.cpp.o[0m
[ 64%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/mainwindowsidebar.cpp.o[0m
[ 65%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/mainwindowstatusbar.cpp.o[0m
[ 66%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/mainwindowviewmodel.cpp.o[0m
[ 66%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/statusfiltersmodel.cpp.o[0m
[ 67%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/torrentsmodel.cpp.o[0m
[ 68%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/torrentsproxymodel.cpp.o[0m
[ 69%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/mainwindow/torrentsview.cpp.o[0m
[ 70%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/serversettings/serversettingsdialog.cpp.o[0m
[ 70%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/serverstatsdialog.cpp.o[0m
[ 71%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/settingsdialog.cpp.o[0m
[ 72%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/torrentproperties/peersmodel.cpp.o[0m
[ 73%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/torrentproperties/torrentfilesmodel.cpp.o[0m
[ 74%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/torrentproperties/torrentpropertiesdialog.cpp.o[0m
[ 75%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/torrentproperties/torrentpropertieswidget.cpp.o[0m
[ 75%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/torrentproperties/trackersmodel.cpp.o[0m
[ 76%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/screens/torrentproperties/trackersviewwidget.cpp.o[0m
[ 77%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/stylehelpers.cpp.o[0m
[ 78%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/widgets/basetreeview.cpp.o[0m
[ 79%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/widgets/commondelegate.cpp.o[0m
[ 79%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/widgets/editlabelswidget.cpp.o[0m
[ 80%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/widgets/listplaceholder.cpp.o[0m
[ 81%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/widgets/remotedirectoryselectionwidget.cpp.o[0m
[ 82%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/widgets/textinputdialog.cpp.o[0m
[ 83%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/widgets/torrentfilesview.cpp.o[0m
[ 84%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/widgets/torrentremotedirectoryselectionwidget.cpp.o[0m
[ 84%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/unixhelpers.cpp.o[0m
[ 85%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/startup/signalhandler_unix.cpp.o[0m
[ 86%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/filemanagerlauncher_freedesktop.cpp.o[0m
[ 87%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ipc/ipcclient_dbus.cpp.o[0m
[ 88%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ipc/ipcserver_dbus.cpp.o[0m
[ 88%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ipc/ipcserver_dbus_service.cpp.o[0m
[ 89%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/iconthemesetup_freedesktop.cpp.o[0m
[ 90%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/ui/notificationscontroller_freedesktop.cpp.o[0m
[ 91%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_dbus_generated/ipc/org.freedesktop.Application.adaptor.cpp.o[0m
[ 92%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_dbus_generated/ipc/org.freedesktop.Application.cpp.o[0m
[ 93%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_dbus_generated/org.freedesktop.portal.Notification.cpp.o[0m
[ 93%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_dbus_generated/org.freedesktop.Notifications.cpp.o[0m
[ 94%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_dbus_generated/org.freedesktop.FileManager1.cpp.o[0m
[ 95%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_objects_autogen/GFLEUOY6XJ/qrc_status.cpp.o[0m
[ 96%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_objects_autogen/WQVHVUYMN6/qrc_translations.cpp.o[0m
[ 97%] [32mBuilding CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_objects_autogen/EWIEGA46WW/qrc_resources.cpp.o[0m
[ 97%] Built target tremotesf_objects
[ 97%] Built target tremotesf_autogen_timestamp_deps
[ 98%] [1m[34mAutomatic MOC for target tremotesf[0m
[ 98%] Built target tremotesf_autogen
[100%] [32mBuilding CXX object src/CMakeFiles/tremotesf.dir/startup/main.cpp.o[0m
[100%] [32mBuilding CXX object src/CMakeFiles/tremotesf.dir/tremotesf_autogen/mocs_compilation.cpp.o[0m
[100%] [1m[32mLinking CXX executable tremotesf[0m
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: warning: libicuuc.so.76, needed by /nix/store/8bz54yy1s5mdvl941hrlhaarak9hqafm-qtbase-6.9.2/lib/libQt6Core.so.6.9.2, may conflict with libicuuc.so.74
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: CMakeFiles/tremotesf_objects.dir/startup/commandlineparser.cpp.o: undefined reference to symbol '_ZN6icu_768ByteSinkD2Ev'
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: /nix/store/hpyfq2n0qr4qj3z1f7d2diw8sql5m84f-icu4c-76.1/lib/libicuuc.so.76: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[2]: *** [src/CMakeFiles/tremotesf.dir/build.make:309: src/tremotesf] Error 1
make[1]: *** [CMakeFiles/Makefile2:349: src/CMakeFiles/tremotesf.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20250929.2832ea4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.2) 2.31.2`
 - nixpkgs: `/nix/store/i78cryn92gv4pjkq1nanc8h3frz48y1m-source`

### Notify maintainers

@sochotnicky 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/451135
