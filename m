From: "tomcharnock-lightcone" <tomcharnock-lightcone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nextcloud-client
Date: Thu, 23 Oct 2025 17:12:52 +0000
Message-ID: <454970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454970
X-GitHub-Login: tomcharnock-lightcone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

After trying to update my nixos system which contains nextcloud-client and it failing I tried 
```
nix shell nixpkgs#nextcloud-client
```
which also fails to build. The log is pasted in the log output section.


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310615122

### Relevant log output

```console
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yvpx3my152bb9fmc8x50yd0x8wgnb3gl-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/xwmx48pnfclqrkjd0165h06nnzm9p4s8-0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
patching file src/common/utility_unix.cpp
Hunk #1 succeeded at 107 (offset 19 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/doc/client -DCMAKE_INSTALL_INFODIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/x3pxj6w295693kl1h8yy0fvrpxf76mag-nextcloud-client-3.17.2-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2 -DBUILD_UPDATER=off -DCMAKE_INSTALL_LIBDIR=lib -DMIRALL_VERSION_SUFFIX= -DQT_OPTIONAL_TOOLS_PATH=/nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0 -DKDE_INSTALL_EXECROOTDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2 -DKDE_INSTALL_BINDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/bin -DKDE_INSTALL_SBINDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/sbin -DKDE_INSTALL_LIBDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/x3pxj6w295693kl1h8yy0fvrpxf76mag-nextcloud-client-3.17.2-dev/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/x3pxj6w295693kl1h8yy0fvrpxf76mag-nextcloud-client-3.17.2-dev/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share -DKDE_INSTALL_DATADIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/x3pxj6w295693kl1h8yy0fvrpxf76mag-nextcloud-client-3.17.2-dev/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/x3pxj6w295693kl1h8yy0fvrpxf76mag-nextcloud-client-3.17.2-dev/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/metainfo -DKDE_INSTALL_QTQCHDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/man -DKDE_INSTALL_INFODIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/etc -DKDE_INSTALL_CONFDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/systemd/user -DKDE_INSTALL_EXECROOTDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2 -DKDE_INSTALL_BINDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/bin -DKDE_INSTALL_SBINDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/sbin -DKDE_INSTALL_LIBDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/x3pxj6w295693kl1h8yy0fvrpxf76mag-nextcloud-client-3.17.2-dev/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/x3pxj6w295693kl1h8yy0fvrpxf76mag-nextcloud-client-3.17.2-dev/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share -DKDE_INSTALL_DATADIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/x3pxj6w295693kl1h8yy0fvrpxf76mag-nextcloud-client-3.17.2-dev/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/x3pxj6w295693kl1h8yy0fvrpxf76mag-nextcloud-client-3.17.2-dev/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/metainfo -DKDE_INSTALL_QTQCHDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/man -DKDE_INSTALL_INFODIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/etc -DKDE_INSTALL_CONFDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2/share/systemd/user -DECM_DIR=/nix/store/6qbd89v49lva9xkhxkjcgnjmzwd92kbg-extra-cmake-modules-5.116.0/share/ECM/cmake -DPROTOC_EXE=/nix/store/izjrnd79npwzbdcjiv0i36dcw3kigny9-protobuf-32.1/bin/protoc -DProtobuf_PROTOC_EXE=/nix/store/izjrnd79npwzbdcjiv0i36dcw3kigny9-protobuf-32.1/bin/protoc -DProtobuf_PROTOC_EXECUTABLE=/nix/store/izjrnd79npwzbdcjiv0i36dcw3kigny9-protobuf-32.1/bin/protoc
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Build of crashreporter disabled.
[0md15dca2ae3b0d6e71c799fb4a439a71bc91cd4c4[0m
-- GIT_SHA1 d15dca2ae3b0d6e71c799fb4a439a71bc91cd4c4
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
[0mCompiling without updater[0m
-- Found OpenSSL: /nix/store/llswcygvgv9x2sa3z6j7i0g5iqqmn5gn-openssl-3.6.0/lib/libcrypto.so (found suitable version "3.6.0", minimum required is "1.1")
-- Found PkgConfig: /nix/store/0skggkamysbh0ksc3582lb69wzrpabcg-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'libp11'
--   Found libp11, version 0.4.13
-- Found ZLIB: /nix/store/z55x0q74zldi64iwamqf8wgrm2iza5rk-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- Found SQLite3: /nix/store/9hpipw45rkdfd37nzsi644c0s4gd3bbn-sqlite-3.50.4-dev/include (found suitable version "3.50.4", minimum required is "3.9.0")
-- Checking for module 'cloudproviders'
--   Found cloudproviders, version 0.3.6
-- Checking for module 'dbus-1'
--   Found dbus-1, version 1.14.10
-- Checking for module 'gio-2.0'
--   Found gio-2.0, version 2.84.4
-- Checking for module 'glib-2.0'
--   Found glib-2.0, version 2.84.4
-- Found OpenGL: /nix/store/as2rg79vk4z7frb7hy27nmadc3fp1a4j-libglvnd-1.7.0/lib/libOpenGL.so
-- Enable use of Qt6 WebEngine module
-- Using Qt 6.10.0 (/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake)
-- Performing Test WITH_FPIC
-- Performing Test WITH_FPIC - Success
-- Performing Test WITH_STACK_PROTECTOR
-- Performing Test WITH_STACK_PROTECTOR - Success
-- Performing Test WITH_FORTIFY_SOURCE
-- Performing Test WITH_FORTIFY_SOURCE - Failed
-- Looking for argp.h
-- Looking for argp.h - found
-- Looking for utimes
-- Looking for utimes - found
-- Looking for lstat
-- Looking for lstat - found
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
[0mlist of plugins suffix;cfapi;xattr[0m
[0mdiscovery suffix[0m
[0m/build/source/src/libsync/vfs/suffix[0m
[0m/build/source/src/libsync/vfs/suffix suffix[0m
-- Added vfsPlugin without tests: suffix
[0mdiscovery cfapi[0m
[0m/build/source/src/libsync/vfs/cfapi[0m
[0m/build/source/src/libsync/vfs/cfapi cfapi[0m
-- Added vfsPlugin without tests: cfapi
[0mdiscovery xattr[0m
[0m/build/source/src/libsync/vfs/xattr[0m
[0m/build/source/src/libsync/vfs/xattr xattr[0m
-- Added vfsPlugin without tests: xattr
[31mCMake Error at src/gui/CMakeLists.txt:10 (message):
  Could not find GuiPrivate component of Qt.  It might be shipped as a
  separate package, please check that.

[0m
-- Configuring incomplete, errors occurred!
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source`

### Notify maintainers

@Kranzes 
@SuperSandro2000 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454970
