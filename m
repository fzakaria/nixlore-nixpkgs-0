From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kmymoney
Date: Tue, 04 Nov 2025 14:47:46 +0000
Message-ID: <458492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458492
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I use flakes, but the same issue appears using channels
```
nix shell nixpkgs#kmymoney
```
### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/312467683

### Relevant log output
```console
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1fw0m97i7p1mrf59jr9y6pwz0mww6v74-kmymoney-5.2.1.tar.xz
source root is kmymoney-5.2.1
setting SOURCE_DATE_EPOCH to timestamp 1754305406 of file "kmymoney-5.2.1/vcpkg.json"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/doc/KMyMoney -DCMAKE_INSTALL_INFODIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/qikdh8kf8sr98qxfc4zb3ykfmba4kqkc-binutils-wrapper-2.44/bin/strip -DCMAKE_RANLIB=/nix/store/qikdh8kf8sr98qxfc4zb3ykfmba4kqkc-binutils-wrapper-2.44/bin/ranlib -DCMAKE_AR=/nix/store/qikdh8kf8sr98qxfc4zb3ykfmba4kqkc-binutils-wrapper-2.44/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1 -DBUILD_WITH_QT6=1 -DKDE_INSTALL_EXECROOTDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1 -DKDE_INSTALL_BINDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/bin -DKDE_INSTALL_SBINDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/sbin -DKDE_INSTALL_LIBDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share -DKDE_INSTALL_DATADIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/metainfo -DKDE_INSTALL_QTQCHDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/man -DKDE_INSTALL_INFODIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/etc -DKDE_INSTALL_CONFDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/systemd/user -DKDE_INSTALL_EXECROOTDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1 -DKDE_INSTALL_BINDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/bin -DKDE_INSTALL_SBINDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/sbin -DKDE_INSTALL_LIBDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share -DKDE_INSTALL_DATADIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/metainfo -DKDE_INSTALL_QTQCHDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/man -DKDE_INSTALL_INFODIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/etc -DKDE_INSTALL_CONFDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1/share/systemd/user -DPROTOC_EXE=/nix/store/izjrnd79npwzbdcjiv0i36dcw3kigny9-protobuf-32.1/bin/protoc -DProtobuf_PROTOC_EXE=/nix/store/izjrnd79npwzbdcjiv0i36dcw3kigny9-protobuf-32.1/bin/protoc -DProtobuf_PROTOC_EXECUTABLE=/nix/store/izjrnd79npwzbdcjiv0i36dcw3kigny9-protobuf-32.1/bin/protoc
-- The CXX compiler identification is GNU 14.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[0mInstalling in /nix/store/y18qaidjiqk71n6hz4y8x848ah0h2l8y-kmymoney-5.2.1. Run /build/kmymoney-5.2.1/build/prefix.sh to set the environment for KMyMoney.[0m
[33mCMake Warning at CMakeLists.txt:108 (message):
  This is the first release with Qt6/KF6 support.  If you find an error,
  please open a bug report at
  https://bugs.kde.org/enter_bug.cgi?product=kmymoney.

[0m
-- cmake version: 4.1.2
-- Found GPG: /nix/store/5q4iip3wwckwk2sc84whzr6dhhaaika8-gpgme-1.24.3-dev/lib/cmake/QGpgmeQt6 (version "1.24.3")
-- Found GpgME::Error::asStdString
-- Found PkgConfig: /nix/store/0skggkamysbh0ksc3582lb69wzrpabcg-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'sqlcipher'
--   Found sqlcipher, version 3.46.1
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/as2rg79vk4z7frb7hy27nmadc3fp1a4j-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/icyb0ffm7i4sajzphnf818firkqlx71h-vulkan-headers-1.4.328.0/include
-- Found Cups: /nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/libcups.so (found version "2.4.14")
-- Found KF6Archive: /nix/store/3cxslfr3wpi0qawas1azgi4dbzjwyrac-karchive-6.19.0-dev/lib/cmake/KF6Archive/KF6ArchiveConfig.cmake (found version "6.19.0")
-- Found KF6CoreAddons: /nix/store/yp7xm3zdszimxxnvvc7g24cqa43nsg97-kcoreaddons-6.19.0-dev/lib/cmake/KF6CoreAddons/KF6CoreAddonsConfig.cmake (found version "6.19.0")
-- Found KF6Config: /nix/store/48mipwjxjzk69iap3mwvh7cfhfnwh3hp-kconfig-6.19.0-dev/lib/cmake/KF6Config/KF6ConfigConfig.cmake (found version "6.19.0")
-- Found KF6ConfigWidgets: /nix/store/nsvnsy493333fxnrdrg1q5nlxl4369ss-kconfigwidgets-6.19.0-dev/lib/cmake/KF6ConfigWidgets/KF6ConfigWidgetsConfig.cmake (found version "6.19.0")
-- Found KF6Crash: /nix/store/ds54clsdrqwrs0ywpx67fj3w3abg6l2j-kcrash-6.19.0-dev/lib/cmake/KF6Crash/KF6CrashConfig.cmake (found version "6.19.0")
-- Found Gettext: /nix/store/m5zldis61kjiylqpxf7jaxs0jsmfq6j4-gettext-0.25.1/bin/msgmerge (found version "0.25.1")
-- Found KF6I18n: /nix/store/dajqzw4ps5k3qqgvf0z7rnd0mkmcixva-ki18n-6.19.0-dev/lib/cmake/KF6I18n/KF6I18nConfig.cmake (found version "6.19.0")
-- Found KF6Completion: /nix/store/g4fvh39875k4kry0ldfvli1qqy7fs00v-kcompletion-6.19.0-dev/lib/cmake/KF6Completion/KF6CompletionConfig.cmake (found version "6.19.0")
-- Found KF6KCMUtils: /nix/store/04dgp63ach4fhpxa0f56wgkl6ijmw4rs-kcmutils-6.19.0-dev/lib/cmake/KF6KCMUtils/KF6KCMUtilsConfig.cmake (found version "6.19.0")
-- Found KF6ItemModels: /nix/store/cdkg4hl900hbz0v7r9j177kcympkafxk-kitemmodels-6.19.0-dev/lib/cmake/KF6ItemModels/KF6ItemModelsConfig.cmake (found version "6.19.0")
-- Found KF6ItemViews: /nix/store/hszdfhibq8xdsnhlip8fqp8h4pvihbpa-kitemviews-6.19.0-dev/lib/cmake/KF6ItemViews/KF6ItemViewsConfig.cmake (found version "6.19.0")
-- Found KF6Service: /nix/store/qkizappm3hvcmslvlqq2vyjrgiz7nxz7-kservice-6.19.0-dev/lib/cmake/KF6Service/KF6ServiceConfig.cmake (found version "6.19.0")
-- Found KF6XmlGui: /nix/store/3pcf06gcd5499dxjg2y2s6v3f7kpnyba-kxmlgui-6.19.0-dev/lib/cmake/KF6XmlGui/KF6XmlGuiConfig.cmake (found version "6.19.0")
-- Found KF6TextWidgets: /nix/store/bxk046vmr69vl33dfjgvcd4dk52acnb8-ktextwidgets-6.19.0-dev/lib/cmake/KF6TextWidgets/KF6TextWidgetsConfig.cmake (found version "6.19.0")
-- Found KF6Notifications: /nix/store/ig9avnighvjkdicqhlkhfwb662jzh1s6-knotifications-6.19.0-dev/lib/cmake/KF6Notifications/KF6NotificationsConfig.cmake (found version "6.19.0")
-- Found X11: /nix/store/nml7jra2yzxg133ssim80aj39f4668gc-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/0bhv7asksrwac04m9vjiqs2hdrm2jrc4-libx11-1.8.12/lib/libX11.so;/nix/store/pxamnydq8sd9jkrdwqwbl6viaz8lh3p9-libxext-1.3.6/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/0bhv7asksrwac04m9vjiqs2hdrm2jrc4-libx11-1.8.12/lib/libX11.so;/nix/store/pxamnydq8sd9jkrdwqwbl6viaz8lh3p9-libxext-1.3.6/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Found KF6KIO: /nix/store/h7za4ifag8jbf8ylkwi7r0hdmzh1nqdy-kio-6.19.1-dev/lib/cmake/KF6KIO/KF6KIOConfig.cmake (found version "6.19.1")
-- Found KF6: success (found suitable version "6.19.0", minimum required is "6.1") found components: Archive CoreAddons Config ConfigWidgets Crash I18n Completion KCMUtils ItemModels ItemViews Service XmlGui TextWidgets Notifications KIO
-- Found KF6DocTools: /nix/store/v7mj667w1mvzxbwsgfwqj98jb65l1ac1-kdoctools-6.19.0-dev/lib/cmake/KF6DocTools/KF6DocToolsConfig.cmake (found version "6.19.0")
-- Found KF6Holidays: /nix/store/fi3lhhi8pl4r3bvkf68yv7pxfjmjh3jg-kholidays-6.19.0-dev/lib/cmake/KF6Holidays/KF6HolidaysConfig.cmake (found version "6.19.0")
-- Found KF6Contacts: /nix/store/8s149hkmys9506rs7i36l01b0q394chk-kcontacts-6.19.0-dev/lib/cmake/KF6Contacts/KF6ContactsConfig.cmake (found version "6.19.0")
-- Found KF6: success (found suitable version "6.19.0", minimum required is "6.1") found components: DocTools Holidays Contacts
-- Found MPIR: /nix/store/qk4yrn13pm57sbn9pij7jp486b4hpraz-mpir-3.0.0/include
-- Found KF6: success (found version "6.19.0") found components: Config
-- Found LibAlkimia: /nix/store/dfi3girn5vfxjv2ajnxyr9h1h8syy296-alkimia-8.2.1/lib/cmake/LibAlkimia6-8.2/LibAlkimia6Config.cmake (version "8.2.1")
-- Could NOT find libofx (missing: libofx_DIR)
-- Checking for module 'libofx'
--   Found libofx, version 0.10.9
-- Found Doxygen: /nix/store/5aw80f6vs2452xswqgyyxm81ydnkgvp2-doxygen-1.14.0/bin/doxygen (found version "1.14.0") found components: doxygen dot
-- Looking for C++ include unistd.h
-- Looking for C++ include unistd.h - found
-- Looking for C++ include pwd.h
-- Looking for C++ include pwd.h - found
-- Looking for C++ include windows.h
-- Looking for C++ include windows.h - not found
-- Looking for C++ include lmcons.h
-- Looking for C++ include lmcons.h - not found
-- Looking for C++ include process.h
-- Looking for C++ include process.h - not found
-- Found Python3: /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13 (found version "3.13.8") found components: Interpreter Development Development.Module Development.Embed
-- Looking for __GLIBC__
-- Looking for __GLIBC__ - found
-- Performing Test _OFFT_IS_64BIT
-- Performing Test _OFFT_IS_64BIT - Success
-- Performing Test HAVE_DATE_TIME
-- Performing Test HAVE_DATE_TIME - Success
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- not found icons_at_20px /build/kmymoney-5.2.1/kmymoney/icons/kmymoney/apps/20-apps-kmymoney.png
--      SQLCIPHER INCLUDE   :  /nix/store/8lnhfpa73i9bdnrgzm5f8j6zn4ykzq20-sqlcipher-4.6.1/include/sqlcipher
--      SQLCIPHER LIBRARIES :  /nix/store/8lnhfpa73i9bdnrgzm5f8j6zn4ykzq20-sqlcipher-4.6.1/lib
[0m
Build type: Release[0m
-- The following REQUIRED packages have not been found:

-- The following OPTIONAL packages have not been found:
 * libofx (required version >= 7.0.0)

-- The following features have been enabled:
 * Encryption, Allows to store your financial data using strong GPG encryption.
 * Doxygen, Generate API documentation with Doxygen (for devs only).
 * Holidays, Allows fetching holidays from KDE PIM system.
 * Forecast view, Adds possibility to calculate forecasts.
 * Reports view, Adds possibility to display chart and table reports.
 * Budget view, Adds possibility to plan a budget.
 * Online job outbox view, Adds outbox for sending online jobs.
 * SQL Storage, Allows storing your financial data in SQL database.
 * LibOFX, Enables OFX import, export, and Direct Connect using LibOFX library.
 * SQLCipher, Allows encrypting your SQLite3 database.
 * Woob, Online banking interface using Woob.
 * iCalendar, iCalendar integration.
 * Internationalization, Generation of i18n files (messages and docs)

-- The following features have been disabled:
 * Address book, Allows fetching payee information from KDE PIM system.
 * SQL Tracer, It traces the SQL queries to the console.
 * IBAN/BIC data, Adds predefined IBAN/BIC numbers to KMyMoney (note: doesn't work yet).
 * KBanking, Interface for the following online banking protocols: HBCI, EBICS, OFX Direct Connect, Paypal
 * Cost center support, Adds support for cost centers (for devs only).
 * Warnings as errors, Enforces all warnings to be reported as errors.
 * Model test, Generate modeltest code (for devs only).
 * QtDesigner, Qt-Designer library support (for devs only).

-- Configuring done (24.0s)
-- Generating done (1.7s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    PROTOC_EXE
    Protobuf_PROTOC_EXE
    Protobuf_PROTOC_EXECUTABLE

[0m
-- Build files have been written to: /build/kmymoney-5.2.1/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash
[  0%] [1m[34mGenerating ts...[0m
[  0%] [1m[34mGenerating po/ca/docs/kmymoney/index.cache.bz2[0m
[  0%] [1m[34mGenerating po/ca/docs/kmymoney/kmymoney.1[0m
[  0%] [1m[34mGenerating mo...[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[  0%] Built target tsfiles-a1563e9df375419829a005a0f37396ef
[  0%] [1m[34mGenerating po/de/docs/kmymoney/index.cache.bz2[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Note: Writing kmymoney.1
[  0%] Built target po-ca-docs-kmymoney-kmymoney-1
[  1%] [1m[34mGenerating po/de/docs/kmymoney/kmymoney.1[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Note: Writing kmymoney.1
[  1%] Built target po-de-docs-kmymoney-kmymoney-1
[  1%] [1m[34mGenerating po/it/docs/kmymoney/index.cache.bz2[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Link element has no content and no Endterm. Nothing to show in the link to details.investments.priceentry
[  1%] Built target pofiles-a1563e9df375419829a005a0f37396ef
[  1%] [1m[34mGenerating po/it/docs/kmymoney/kmymoney.1[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Note: Writing kmymoney.1
[  1%] Built target po-de-docs-kmymoney-index-cache-bz2
[  1%] Built target po-it-docs-kmymoney-kmymoney-1
[  1%] [1m[34mGenerating po/nl/docs/kmymoney/index.cache.bz2[0m
[  1%] [1m[34mGenerating po/nl/docs/kmymoney/kmymoney.1[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[  1%] Built target po-ca-docs-kmymoney-index-cache-bz2
[  1%] [1m[34mGenerating po/pt/docs/kmymoney/kmymoney.1[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Note: Writing kmymoney.1
[  1%] Built target po-nl-docs-kmymoney-kmymoney-1
[  1%] [1m[34mGenerating po/pt_BR/docs/kmymoney/kmymoney.1[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Note: Writing kmymoney.1
[  1%] Built target po-pt-docs-kmymoney-kmymoney-1
[  1%] [1m[34mGenerating po/ru/docs/kmymoney/index.cache.bz2[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Note: Writing kmymoney.1
[  1%] Built target po-pt-BR-docs-kmymoney-kmymoney-1
[  1%] [1m[34mGenerating po/ru/docs/kmymoney/kmymoney.1[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Note: Writing kmymoney.1
[  1%] Built target po-ru-docs-kmymoney-kmymoney-1
[  1%] [1m[34mGenerating po/sv/docs/kmymoney/kmymoney.1[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Note: Writing kmymoney.1
[  1%] Built target po-sv-docs-kmymoney-kmymoney-1
[  2%] [1m[34mGenerating po/uk/docs/kmymoney/index.cache.bz2[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[  2%] Built target po-it-docs-kmymoney-index-cache-bz2
[  2%] [1m[34mGenerating po/uk/docs/kmymoney/kmymoney.1[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Note: Writing kmymoney.1
[  2%] Built target po-uk-docs-kmymoney-kmymoney-1
[  2%] Built target kmm_icons_autogen_timestamp_deps
[  2%] Built target kmm_payeeidentifier_autogen_timestamp_deps
[  2%] Built target kmm_plugin_autogen_timestamp_deps
[  2%] Built target kmm_keychain_autogen_timestamp_deps
[  2%] Built target kmm_menuactionexchanger_autogen_timestamp_deps
[  2%] Built target kmm_settings_autogen_timestamp_deps
[  2%] Built target kmm_utils_platformtools_autogen_timestamp_deps
[  2%] Built target kmm_url_autogen_timestamp_deps
[  2%] Built target kmm_codec_autogen_timestamp_deps
[  2%] Built target kmm_yesno_autogen_timestamp_deps
[  2%] Built target kmm_menus_autogen_timestamp_deps
[  2%] Built target kmm_selections_autogen_timestamp_deps
[  2%] Built target kmm_gpgfile_autogen_timestamp_deps
[  2%] Built target kmm_printer_autogen_timestamp_deps
[  2%] Built target kmm_textbrowser_autogen_timestamp_deps
[  2%] Built target kmm_utils_validators_autogen_timestamp_deps
[  2%] Built target csvimporter_settings_static_autogen_timestamp_deps
[  2%] Built target kmm_kcmodule_autogen_timestamp_deps
[  2%] Built target icalendar_settings_static_autogen_timestamp_deps
[  2%] Built target checkprinting_settings_static_autogen_timestamp_deps
[  2%] Built target forecast_settings_static_autogen_timestamp_deps
[  2%] Built target qsqlcipher_autogen_timestamp_deps
[  2%] Built target woob_dialogs_autogen_timestamp_deps
[  2%] Built target woob_interface_autogen_timestamp_deps
[  3%] [1m[34mGenerating index.cache.bz2[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[  3%] Built target po-nl-docs-kmymoney-index-cache-bz2
[  3%] [1m[34mGenerating kmymoney.1[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Note: Writing kmymoney.1
[  3%] Built target doc-kmymoney-1
[  3%] Built target po-ru-docs-kmymoney-index-cache-bz2
[  3%] [1m[34mAutomatic MOC for target kmm_icons[0m
[  3%] [1m[34mAutomatic MOC for target kmm_payeeidentifier[0m
[  3%] Built target kmm_payeeidentifier_autogen
[  3%] Built target kmm_icons_autogen
[  3%] [1m[34mAutomatic MOC for target kmm_keychain[0m
[  3%] [1m[34mAutomatic MOC for target kmm_plugin[0m
[  3%] Built target kmm_keychain_autogen
[  3%] [1m[34mAutomatic MOC for target kmm_menuactionexchanger[0m
[  3%] Built target po-uk-docs-kmymoney-index-cache-bz2
[  3%] [1m[34mAutomatic MOC for target kmm_settings[0m
[  3%] Built target kmm_settings_autogen
[  3%] [1m[34mAutomatic MOC for target kmm_utils_platformtools[0m
[  3%] Built target kmm_utils_platformtools_autogen
[  3%] [1m[34mAutomatic MOC for target kmm_url[0m
[  3%] Built target kmm_url_autogen
[  3%] [1m[34mAutomatic MOC for target kmm_codec[0m
[  3%] Built target kmm_menuactionexchanger_autogen
[  3%] [1m[34mAutomatic MOC for target kmm_yesno[0m
[  3%] Built target kmm_codec_autogen
[  3%] [1m[34mAutomatic MOC for target kmm_menus[0m
[  3%] Built target kmm_yesno_autogen
[  3%] Built target doc-index-cache-bz2
[  3%] [1m[34mAutomatic MOC for target kmm_gpgfile[0m
[  3%] [1m[34mAutomatic MOC for target kmm_selections[0m
[  3%] Built target kmm_menus_autogen
[  4%] [1m[34mAutomatic MOC for target kmm_printer[0m
[  4%] Built target kmm_selections_autogen
[  4%] [1m[34mAutomatic MOC for target kmm_textbrowser[0m
[  4%] Built target kmm_printer_autogen
[  4%] [1m[34mAutomatic MOC for target kmm_utils_validators[0m
[  4%] Built target kmm_textbrowser_autogen
[  4%] [1m[34mAutomatic MOC for target csvimporter_settings_static[0m
[  4%] Built target csvimporter_settings_static_autogen
[  4%] [1m[34mAutomatic MOC for target kmm_kcmodule[0m
[  4%] Built target kmm_plugin_autogen
[  4%] [1m[34mAutomatic MOC for target icalendar_settings_static[0m
[  4%] Built target kmm_kcmodule_autogen
[  4%] [1m[34mAutomatic MOC for target checkprinting_settings_static[0m
[  4%] Built target icalendar_settings_static_autogen
[  4%] [1m[34mAutomatic MOC for target forecast_settings_static[0m
[  4%] Built target kmm_gpgfile_autogen
[  4%] [1m[34mAutomatic MOC for target qsqlcipher[0m
[  4%] Built target checkprinting_settings_static_autogen
[  4%] Built target forecast_settings_static_autogen
[  4%] [1m[34mAutomatic MOC for target woob_dialogs[0m
[  4%] [1m[34mAutomatic MOC for target woob_interface[0m
[  4%] Built target kmm_utils_validators_autogen
[  4%] Built target woob_interface_autogen
[  4%] [1m[34mGenerating qrc_kmm_icons.cpp[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[  4%] [32mBuilding CXX object kmymoney/mymoney/payeeidentifier/CMakeFiles/kmm_payeeidentifier.dir/kmm_payeeidentifier_autogen/mocs_compilation.cpp.o[0m
[  4%] [32mBuilding CXX object kmymoney/mymoney/payeeidentifier/CMakeFiles/kmm_payeeidentifier.dir/payeeidentifier.cpp.o[0m
[  4%] Built target qsqlcipher_autogen
[  4%] [32mBuilding CXX object kmymoney/interfaces/CMakeFiles/kmm_plugin.dir/kmm_plugin_autogen/mocs_compilation.cpp.o[0m
[  4%] [32mBuilding CXX object kmymoney/icons/CMakeFiles/kmm_icons.dir/kmm_icons_autogen/mocs_compilation.cpp.o[0m
[  4%] Built target woob_dialogs_autogen
[  4%] [32mBuilding CXX object kmymoney/icons/CMakeFiles/kmm_icons.dir/icons.cpp.o[0m
[  4%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_keychain.dir/kmm_keychain_autogen/mocs_compilation.cpp.o[0m
[  4%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_keychain.dir/kmmkeychain.cpp.o[0m
[  4%] [1m[32mLinking CXX shared library ../../../lib/libkmm_payeeidentifier.so[0m
[  5%] Built target kmm_payeeidentifier
[  5%] [32mBuilding CXX object kmymoney/interfaces/CMakeFiles/kmm_plugin.dir/appinterface.cpp.o[0m
[  5%] [32mBuilding CXX object kmymoney/icons/CMakeFiles/kmm_icons.dir/qrc_kmm_icons.cpp.o[0m
[  5%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_menuactionexchanger.dir/kmm_menuactionexchanger_autogen/mocs_compilation.cpp.o[0m
[  5%] [1m[32mLinking CXX shared library ../../lib/libkmm_keychain.so[0m
[  5%] [32mBuilding CXX object kmymoney/interfaces/CMakeFiles/kmm_plugin.dir/importinterface.cpp.o[0m
[  5%] Built target kmm_keychain
[  5%] [32mBuilding CXX object kmymoney/interfaces/CMakeFiles/kmm_plugin.dir/kmymoneyplugin.cpp.o[0m
[  5%] [1m[32mLinking CXX shared library ../../lib/libkmm_icons.so[0m
[  5%] Built target kmm_icons
[  6%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_menuactionexchanger.dir/kmm_menuactionexchanger.cpp.o[0m
[  7%] [32mBuilding CXX object kmymoney/interfaces/CMakeFiles/kmm_plugin.dir/statementinterface.cpp.o[0m
[  7%] [1m[34mGenerating kmymoneysettings.h, kmymoneysettings.cpp[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[  7%] [32mBuilding CXX object kmymoney/settings/CMakeFiles/kmm_settings.dir/kmm_settings_autogen/mocs_compilation.cpp.o[0m
[  7%] [32mBuilding CXX object kmymoney/settings/CMakeFiles/kmm_settings.dir/kmymoneysettings.cpp.o[0m
[  7%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_utils_platformtools.dir/kmm_utils_platformtools_autogen/mocs_compilation.cpp.o[0m
[  7%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_utils_platformtools.dir/platformtools_gnu.cpp.o[0m
[  7%] [32mBuilding CXX object kmymoney/interfaces/CMakeFiles/kmm_plugin.dir/viewinterface.cpp.o[0m
[  7%] [1m[32mLinking CXX shared library ../../lib/libkmm_menuactionexchanger.so[0m
[  7%] [1m[32mLinking CXX static library ../../lib/libkmm_utils_platformtools.a[0m
[  7%] Built target kmm_utils_platformtools
[  7%] [32mBuilding CXX object kmymoney/interfaces/CMakeFiles/kmm_plugin.dir/onlinepluginextended.cpp.o[0m
[  7%] Built target kmm_menuactionexchanger
[  8%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_url.dir/kmm_url_autogen/mocs_compilation.cpp.o[0m
[  8%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_url.dir/kmmurl.cpp.o[0m
[  8%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_codec.dir/kmm_codec_autogen/mocs_compilation.cpp.o[0m
[  8%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_codec.dir/kmm_codec.cpp.o[0m
[  8%] [32mBuilding CXX object kmymoney/interfaces/CMakeFiles/kmm_plugin.dir/interfaceloader.cpp.o[0m
[  8%] [1m[32mLinking CXX shared library ../../lib/libkmm_plugin.so[0m
[  8%] [1m[32mLinking CXX static library ../../lib/libkmm_url.a[0m
[  8%] Built target kmm_url
[  8%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_yesno.dir/kmm_yesno_autogen/mocs_compilation.cpp.o[0m
[  8%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_yesno.dir/kmmyesno.cpp.o[0m
[  8%] Built target kmm_plugin
[  8%] [32mBuilding CXX object kmymoney/menus/CMakeFiles/kmm_menus.dir/kmm_menus_autogen/mocs_compilation.cpp.o[0m
[  8%] [32mBuilding CXX object kmymoney/menus/CMakeFiles/kmm_menus.dir/menuenums.cpp.o[0m
[  9%] [1m[32mLinking CXX shared library ../../lib/libkmm_settings.so[0m
[  9%] Built target kmm_settings
[  9%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_selections.dir/kmm_selections_autogen/mocs_compilation.cpp.o[0m
[  9%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_selections.dir/selectedobjects.cpp.o[0m
[  9%] [1m[32mLinking CXX shared library ../../lib/libkmm_yesno.so[0m
[  9%] [1m[32mLinking CXX shared library ../../lib/libkmm_menus.so[0m
[  9%] Built target kmm_yesno
[  9%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_gpgfile.dir/kmm_gpgfile_autogen/mocs_compilation.cpp.o[0m
[  9%] Built target kmm_menus
[  9%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_gpgfile.dir/kgpgfile.cpp.o[0m
[  9%] [1m[32mLinking CXX shared library ../../lib/libkmm_codec.so[0m
[  9%] Built target kmm_codec
[  9%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_printer.dir/kmm_printer_autogen/mocs_compilation.cpp.o[0m
[  9%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_printer.dir/kmm_printer.cpp.o[0m
[  9%] [1m[32mLinking CXX shared library ../../lib/libkmm_selections.so[0m
[  9%] Built target kmm_selections
[  9%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_textbrowser.dir/kmm_textbrowser_autogen/mocs_compilation.cpp.o[0m
[  9%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_textbrowser.dir/kmmtextbrowser.cpp.o[0m
[ 10%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_utils_validators.dir/kmm_utils_validators_autogen/mocs_compilation.cpp.o[0m
[ 10%] [1m[32mLinking CXX shared library ../../lib/libkmm_printer.so[0m
[ 11%] [1m[32mLinking CXX shared library ../../lib/libkmm_gpgfile.so[0m
[ 11%] Built target kmm_printer
[ 11%] [1m[34mGenerating pluginsettings.h, pluginsettings.cpp[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 11%] [32mBuilding CXX object kmymoney/plugins/csv/import/CMakeFiles/csvimporter_settings_static.dir/csvimporter_settings_static_autogen/mocs_compilation.cpp.o[0m
[ 11%] [32mBuilding CXX object kmymoney/plugins/csv/import/CMakeFiles/csvimporter_settings_static.dir/pluginsettings.cpp.o[0m
[ 11%] Built target kmm_gpgfile
[ 11%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_utils_validators.dir/charvalidator.cpp.o[0m
[ 12%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_kcmodule.dir/kmm_kcmodule_autogen/mocs_compilation.cpp.o[0m
[ 12%] [1m[32mLinking CXX static library ../../lib/libkmm_textbrowser.a[0m
[ 12%] Built target kmm_textbrowser
[ 12%] [32mBuilding CXX object kmymoney/misc/CMakeFiles/kmm_utils_validators.dir/validators.cpp.o[0m
[ 12%] [1m[32mLinking CXX static library ../../lib/libkmm_kcmodule.a[0m
[ 12%] Built target kmm_kcmodule
[ 12%] Built target qifimporter_autogen_timestamp_deps
[ 12%] [1m[34mGenerating icalendarsettings.h, icalendarsettings.cpp[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 12%] [32mBuilding CXX object kmymoney/plugins/icalendar/export/CMakeFiles/icalendar_settings_static.dir/icalendar_settings_static_autogen/mocs_compilation.cpp.o[0m
[ 13%] [32mBuilding CXX object kmymoney/plugins/icalendar/export/CMakeFiles/icalendar_settings_static.dir/icalendarsettings.cpp.o[0m
[ 13%] [1m[34mGenerating checkprintingsettings.h, checkprintingsettings.cpp[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 13%] [32mBuilding CXX object kmymoney/plugins/checkprinting/CMakeFiles/checkprinting_settings_static.dir/checkprinting_settings_static_autogen/mocs_compilation.cpp.o[0m
[ 13%] [32mBuilding CXX object kmymoney/plugins/checkprinting/CMakeFiles/checkprinting_settings_static.dir/checkprintingsettings.cpp.o[0m
[ 13%] [1m[32mLinking CXX static library ../../lib/libkmm_utils_validators.a[0m
[ 13%] Built target kmm_utils_validators
[ 13%] [1m[34mGenerating forecastviewsettings.h, forecastviewsettings.cpp[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
No entries.
[ 13%] [32mBuilding CXX object kmymoney/plugins/views/forecast/CMakeFiles/forecast_settings_static.dir/forecast_settings_static_autogen/mocs_compilation.cpp.o[0m
[ 13%] [32mBuilding CXX object kmymoney/plugins/views/forecast/CMakeFiles/forecast_settings_static.dir/forecastviewsettings.cpp.o[0m
[ 13%] [1m[32mLinking CXX static library ../../../../lib/libcsvimporter_settings_static.a[0m
[ 13%] Built target csvimporter_settings_static
[ 13%] Built target kcm_reportsview_autogen_timestamp_deps
[ 13%] Built target kcm_xmlstorage_autogen_timestamp_deps
[ 13%] [32mBuilding CXX object kmymoney/plugins/sqlcipher/CMakeFiles/qsqlcipher.dir/qsqlcipher_autogen/mocs_compilation.cpp.o[0m
[ 13%] [1m[32mLinking CXX static library ../../../../lib/libicalendar_settings_static.a[0m
[ 13%] Built target icalendar_settings_static
[ 13%] [32mBuilding CXX object kmymoney/plugins/sqlcipher/CMakeFiles/qsqlcipher.dir/smain.cpp.o[0m
[ 13%] [1m[32mLinking CXX static library ../../../lib/libcheckprinting_settings_static.a[0m
[ 13%] Built target checkprinting_settings_static
[ 13%] [32mBuilding CXX object kmymoney/plugins/sqlcipher/CMakeFiles/qsqlcipher.dir/qsql_sqlite.cpp.o[0m
[ 13%] [1m[34mGenerating ui_accountsettings.h[0m
[ 13%] [1m[34mGenerating ui_mapaccountwizard.h[0m
[ 13%] [32mBuilding CXX object kmymoney/plugins/woob/dialogs/CMakeFiles/woob_dialogs.dir/woob_dialogs_autogen/mocs_compilation.cpp.o[0m
[ 14%] [1m[32mLinking CXX static library ../../../../lib/libforecast_settings_static.a[0m
[ 14%] Built target forecast_settings_static
[ 14%] [32mBuilding CXX object kmymoney/plugins/woob/dialogs/CMakeFiles/woob_dialogs.dir/mapaccountwizard.cpp.o[0m
[01m[K/build/kmymoney-5.2.1/kmymoney/plugins/sqlcipher/qsql_sqlite.cpp:37:10:[m[K [01;31m[Kfatal error: [m[KQtSql/private/qsqlcachedresult_p.h: No such file or directory
   37 | #include [01;31m[K<QtSql/private/qsqlcachedresult_p.h>[m[K
      |          [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
compilation terminated.
make[2]: *** [kmymoney/plugins/sqlcipher/CMakeFiles/qsqlcipher.dir/build.make:113: kmymoney/plugins/sqlcipher/CMakeFiles/qsqlcipher.dir/qsql_sqlite.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 14%] [32mBuilding CXX object kmymoney/plugins/woob/dialogs/CMakeFiles/woob_dialogs.dir/accountsettings.cpp.o[0m
make[1]: *** [CMakeFiles/Makefile2:7043: kmymoney/plugins/sqlcipher/CMakeFiles/qsqlcipher.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 15%] [1m[32mLinking CXX static library ../../../../lib/libwoob_dialogs.a[0m
[ 15%] Built target woob_dialogs
make: *** [Makefile:136: all] Error 2
```
### Additional context

There was a PR trying to fix kmymoney a week ago trying to fix builds with Qt 6, and these build failures all fail due to missing Qt headers (the file name is different every time).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251028.08dacfc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/p6gvrb36n5dh0cdg6d77rkpapy5kc0gq-source`

### Notify maintainers

@aidalgol @das-g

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458492
