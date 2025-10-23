From: "joeljosephreji" <joeljosephreji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: copyq
Date: Thu, 23 Oct 2025 15:40:35 +0000
Message-ID: <454945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454945
X-GitHub-Login: joeljosephreji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Building the package results in the error, there is no built package in the cache

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310371003

### Relevant log output

```console
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/jmngxjdc47p96ziqrfma10wjdmyvrb75-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/doc/copyq -DCMAKE_INSTALL_INFODIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0 -DWITH_QT6:BOOL=TRUE -DQT_OPTIONAL_TOOLS_PATH=/nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0 -DKDE_INSTALL_EXECROOTDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0 -DKDE_INSTALL_BINDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/bin -DKDE_INSTALL_SBINDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/sbin -DKDE_INSTALL_LIBDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share -DKDE_INSTALL_DATADIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/metainfo -DKDE_INSTALL_QTQCHDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/man -DKDE_INSTALL_INFODIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/etc -DKDE_INSTALL_CONFDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/systemd/user -DKDE_INSTALL_EXECROOTDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0 -DKDE_INSTALL_BINDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/bin -DKDE_INSTALL_SBINDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/sbin -DKDE_INSTALL_LIBDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share -DKDE_INSTALL_DATADIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/metainfo -DKDE_INSTALL_QTQCHDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/man -DKDE_INSTALL_INFODIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/etc -DKDE_INSTALL_CONFDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/zvcn4liprwkq4xjv6sjb7iyi2p4xh477-CopyQ-11.0.0/share/systemd/user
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
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/as2rg79vk4z7frb7hy27nmadc3fp1a4j-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/icyb0ffm7i4sajzphnf818firkqlx71h-vulkan-headers-1.4.328.0/include
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Building CopyQ version 11.0.0.
-- Found KF6Notifications: /nix/store/ig9avnighvjkdicqhlkhfwb662jzh1s6-knotifications-6.19.0-dev/lib/cmake/KF6Notifications/KF6NotificationsConfig.cmake (found version "6.19.0")
-- Found KF6StatusNotifierItem: /nix/store/4081w1dllvjiv147jkmfpzab13xablhv-kstatusnotifieritem-6.19.0-dev/lib/cmake/KF6StatusNotifierItem/KF6StatusNotifierItemConfig.cmake (found version "6.19.0")
-- Found KF6: success (found suitable version "6.19.0", minimum required is "5.248.0") found components: Notifications StatusNotifierItem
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
-- Building for X11 window system.
-- Found Wayland_Client: /nix/store/sk1nyvzlzffrmk2xmy14rswyafhp7bz8-wayland-1.24.0/lib/libwayland-client.so (found version "1.24.0")
-- Found Wayland: /nix/store/sk1nyvzlzffrmk2xmy14rswyafhp7bz8-wayland-1.24.0/lib/libwayland-client.so (found suitable version "1.24.0", minimum required is "1.15") found components: Client
-- Found Wayland_Server: /nix/store/sk1nyvzlzffrmk2xmy14rswyafhp7bz8-wayland-1.24.0/lib/libwayland-server.so (found version "1.24.0")
-- Found Wayland_Cursor: /nix/store/sk1nyvzlzffrmk2xmy14rswyafhp7bz8-wayland-1.24.0/lib/libwayland-cursor.so (found version "1.24.0")
-- Found Wayland_Egl: /nix/store/sk1nyvzlzffrmk2xmy14rswyafhp7bz8-wayland-1.24.0/lib/libwayland-egl.so (found version "18.1.0")
-- Found Wayland: /nix/store/sk1nyvzlzffrmk2xmy14rswyafhp7bz8-wayland-1.24.0/lib/libwayland-client.so;/nix/store/sk1nyvzlzffrmk2xmy14rswyafhp7bz8-wayland-1.24.0/lib/libwayland-server.so;/nix/store/sk1nyvzlzffrmk2xmy14rswyafhp7bz8-wayland-1.24.0/lib/libwayland-cursor.so;/nix/store/sk1nyvzlzffrmk2xmy14rswyafhp7bz8-wayland-1.24.0/lib/libwayland-egl.so (found version "1.24.0")
-- Found WaylandScanner: /nix/store/pd0fbk9yrygb8c5p36j4cazpf6lw8v75-wayland-scanner-1.24.0-bin/bin/wayland-scanner
-- Configuring done (6.4s)
CMake Error at src/CMakeLists.txt:137 (target_link_libraries):
  Target "copyq" links to:

    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



-- Generating done (0.2s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


CMake Generate step failed.  Build files cannot be regenerated correctly.
```

### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/87ds8jf53m7n8xscxgkfgwcc8dyj1qki-stdenv-linux
copying path '/nix/store/87ds8jf53m7n8xscxgkfgwcc8dyj1qki-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.3, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source`

### Notify maintainers

@Artturin 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454945
