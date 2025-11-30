From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: elf-dissector
Date: Sun, 30 Nov 2025 14:54:54 +0000
Message-ID: <466584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466584
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```
nix-shell -p elf-dissector
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
this derivation will be built:
  /nix/store/zwvdwxwb946hd2wjyn3dqjsbdjyl84sh-elf-dissector-unstable-2023-12-24.drv
building '/nix/store/zwvdwxwb946hd2wjyn3dqjsbdjyl84sh-elf-dissector-unstable-2023-12-24.drv'...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/zskn3nci83wslp0yc2wxbrdqysriggaq-source
source root is source
Running phase: patchPhase
applying patch /nix/store/hi1jm9rpnfrsjk01ki2b92npk5qckzqf-fix_build_for_src_lib_disassembler_disassembler.diff
patching file src/lib/disassmbler/disassembler.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/doc/elf-dissector -DCMAKE_INSTALL_INFODIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/include -DCMAKE_INSTALL_SBINDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib -DCMAKE_STRIP=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24 -DKDE_INSTALL_EXECROOTDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24 -DKDE_INSTALL_BINDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/bin -DKDE_INSTALL_SBINDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/sbin -DKDE_INSTALL_LIBDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share -DKDE_INSTALL_DATADIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5DIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/metainfo -DKDE_INSTALL_MANDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/man -DKDE_INSTALL_INFODIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/etc -DKDE_INSTALL_CONFDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/etc/xdg/autostart -DKDE_INSTALL_QTPLUGINDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib/qt-5.15.18/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib/qt-5.15.18/plugins -DKDE_INSTALL_QMLDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib/qt-5.15.18/qml -DECM_DIR=/nix/store/plbsvqpmm1s188i89mf5ib2qlh53zpdk-extra-cmake-modules-5.116.0/share/ECM/cmake
CMake Error at CMakeLists.txt:2 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
error: Cannot build '/nix/store/zwvdwxwb946hd2wjyn3dqjsbdjyl84sh-elf-dissector-unstable-2023-12-24.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24
       Last 21 log lines:
       > Running phase: qtPreHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/zskn3nci83wslp0yc2wxbrdqysriggaq-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/hi1jm9rpnfrsjk01ki2b92npk5qckzqf-fix_build_for_src_lib_disassembler_disassembler.diff
       > patching file src/lib/disassmbler/disassembler.cpp
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/doc/elf-dissector -DCMAKE_INSTALL_INFODIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/include -DCMAKE_INSTALL_SBINDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib -DCMAKE_STRIP=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24 -DKDE_INSTALL_EXECROOTDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24 -DKDE_INSTALL_BINDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/bin -DKDE_INSTALL_SBINDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/sbin -DKDE_INSTALL_LIBDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share -DKDE_INSTALL_DATADIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5DIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/metainfo -DKDE_INSTALL_MANDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/man -DKDE_INSTALL_INFODIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/etc -DKDE_INSTALL_CONFDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/etc/xdg/autostart -DKDE_INSTALL_QTPLUGINDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib/qt-5.15.18/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib/qt-5.15.18/plugins -DKDE_INSTALL_QMLDIR=/nix/store/gz6wwj0hkkvkcrw5rd16w49c8jfa4x1p-elf-dissector-unstable-2023-12-24/lib/qt-5.15.18/qml -DECM_DIR=/nix/store/plbsvqpmm1s188i89mf5ib2qlh53zpdk-extra-cmake-modules-5.116.0/share/ECM/cmake
       > CMake Error at CMakeLists.txt:2 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/zwvdwxwb946hd2wjyn3dqjsbdjyl84sh-elf-dissector-unstable-2023-12-24.drv
```
### Additional context

_No response_

### System metadata
``` 
- system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, Athena OS Nix, 26.05 (Yarara), 26.05pre903292.2fad6eac6077`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6dfdza7m1wcp5ykldva89y98l3xdyzj4-nixos/nixos`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@philiptaron

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466584
