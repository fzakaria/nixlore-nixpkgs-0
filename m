From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: 1.3.3 -> 1.3.5
Date: Thu, 23 Apr 2026 09:48:15 +0000
Message-ID: <512652.c4303396285@nixpkgs.nixlore.dev>
In-Reply-To: <512652@nixpkgs.nixlore.dev>
References: <512652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512652#issuecomment-4303396285
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512652`
Commit: `27a6b882d6a3cf475f3d83773161ff42b554720f`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- kdePackages.itinerary
- kdePackages.itinerary.debug
- kdePackages.itinerary.dev
- kdePackages.itinerary.devtools

  :x: 1 package failed to build:

- klassy

  :white_check_mark: 127 packages built:

- easyeffects
- easyeffects.debug
- gnome-packagekit
- gnome-software
- gnomeExtensions.easyeffects-preset-selector
- haruna
- kara
- kde-rounded-corners
- kdePackages.breeze
- kdePackages.breeze-gtk
- kdePackages.breeze-gtk.debug
- kdePackages.breeze-gtk.dev
- kdePackages.breeze-gtk.devtools
- kdePackages.breeze.debug
- kdePackages.breeze.dev
- kdePackages.breeze.qt5
- kdePackages.dolphin
- kdePackages.dolphin-plugins
- kdePackages.dolphin-plugins.debug
- kdePackages.dolphin-plugins.dev
- kdePackages.dolphin-plugins.devtools
- kdePackages.dolphin.debug
- kdePackages.dolphin.dev
- kdePackages.dolphin.devtools
- kdePackages.dynamic-workspaces
- kdePackages.frameworkintegration
- kdePackages.frameworkintegration.debug
- kdePackages.frameworkintegration.dev
- kdePackages.frameworkintegration.devtools
- kdePackages.karousel
- kdePackages.kdenetwork-filesharing
- kdePackages.kdenetwork-filesharing.debug
- kdePackages.kdenetwork-filesharing.dev
- kdePackages.kdenetwork-filesharing.devtools
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.kinfocenter
- kdePackages.kinfocenter.debug
- kdePackages.kinfocenter.dev
- kdePackages.kinfocenter.devtools
- kdePackages.koi
- kdePackages.krohnkite
- kdePackages.kwin
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.kwin.debug
- kdePackages.kwin.dev
- kdePackages.kwin.devtools
- kdePackages.kzones
- kdePackages.oxygen
- kdePackages.oxygen.debug
- kdePackages.oxygen.dev
- kdePackages.oxygen.qt5
- kdePackages.packagekit-qt (qt6Packages.packagekit-qt)
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-integration
- kdePackages.plasma-integration.debug
- kdePackages.plasma-integration.dev
- kdePackages.plasma-integration.qt5
- kdePackages.plasma-login-manager
- kdePackages.plasma-login-manager.debug
- kdePackages.plasma-login-manager.dev
- kdePackages.plasma-login-manager.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-setup
- kdePackages.plasma-setup.debug
- kdePackages.plasma-setup.dev
- kdePackages.plasma-setup.devtools
- kdePackages.plasma-welcome
- kdePackages.plasma-welcome.debug
- kdePackages.plasma-welcome.dev
- kdePackages.plasma-welcome.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.plasma-workspace.sessions
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- kdePackages.xdg-desktop-portal-kde
- kdePackages.xdg-desktop-portal-kde.debug
- kdePackages.xdg-desktop-portal-kde.dev
- kdePackages.xdg-desktop-portal-kde.devtools
- nordic
- nordic.sddm
- packagekit
- packagekit.dev
- packagekit.devdoc
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- simple-scan
- system-config-printer
- utterly-nord-plasma

---

Error logs: `x86_64-linux`

klassy
<pre>/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ -DKCOREADDONS_LIB -DKLASSY_GIT_MASTER=0 -DKLASSY_VERSION=\&quot;6.5.3\&quot; -DKPLUGINFACTORY_PLUGIN_CLASS_INTERNAL_NAME=klassystyleconfig_factory -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_QMLINTEGRATION_LIB -DQT_QML_LIB -DQT_WIDGETS_LIB -DTRANSLATION_DOMAIN=\&quot;klassy_style_config\&quot; -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -Dklassystyleconfig_EXPORTS -I/build/source/build/kstyle6/config -I/build/source/kstyle/config -I/build/source/build/kstyle6/config/klassystyleconfig_autogen/include -I/build/source/kstyle/animations -I/build/source/kstyle/debug -I/build/source/libbreezecommon -I/build/source/build/libbreezecommon6 -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/mkspecs/linux-g++ -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtWidgets -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtDBus -isystem /nix/store/80i8cngma2i9bvmklw1fw0qgwy66pgsd-kcoreaddons-6.25.0-dev/include/KF6/KCoreAddons -isystem /nix/store/31hyig8cppbfg60vl5gslifvdfz7fc1c-kconfig-6.25.0-dev/include/KF6/KConfig -isystem /nix/store/31hyig8cppbfg60vl5gslifvdfz7fc1c-kconfig-6.25.0-dev/include/KF6/KConfigCore -isystem /nix/store/nqd0hjnzhiwiq1ldsb8pxyypahhz27p0-kconfigwidgets-6.25.0-dev/include/KF6/KConfigWidgets -isystem /nix/store/4d9fmz8glh4zdniwag3wfc93l9s42f64-kwidgetsaddons-6.25.0-dev/include/KF6/KWidgetsAddons -isystem /nix/store/31hyig8cppbfg60vl5gslifvdfz7fc1c-kconfig-6.25.0-dev/include/KF6/KConfigGui -isystem /nix/store/xl0yxmg5133gplghgaj0d2wvhms8id13-kcolorscheme-6.25.0-dev/include/KF6/KColorScheme -isystem /nix/store/4qm49jn18vrm8fzabyz248nnn871dk2y-ki18n-6.25.0-dev/include/KF6/KI18n -isystem /nix/store/y61mcazkhmxblibvzcb6hs128z7rmd2f-kcmutils-6.25.0-dev/include/KF6/KCMUtils -isystem /nix/store/y61mcazkhmxblibvzcb6hs128z7rmd2f-kcmutils-6.25.0-dev/include/KF6/KCMUtilsQuick -isystem /nix/store/lwa1k7ni8d4ljj44mzzlagk4qnngrsr8-qtdeclarative-6.11.0/include/QtQml -isystem /nix/store/lwa1k7ni8d4ljj44mzzlagk4qnngrsr8-qtdeclarative-6.11.0/include/QtQmlIntegration -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtNetwork -isystem /nix/store/y61mcazkhmxblibvzcb6hs128z7rmd2f-kcmutils-6.25.0-dev/include/KF6/KCMUtilsCore -fno-operator-names -fno-exceptions -Wall -Wextra -Wcast-align -Wchar-subscripts -Wformat-security -Wno-long-long -Wpointer-arith -Wundef -Wnon-virtual-dtor -Woverloaded-virtual -Werror=return-type -Werror=init-self -Wvla -Wdate-time -Wsuggest-override -Wlogical-op -fdiagnostics-color=always -O3 -DNDEBUG -std=gnu++20 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -fPIC -MD -MT kstyle6/config/CMakeFiles/klassystyleconfig.dir/klassystyleconfig_autogen/mocs_compilation.cpp.o -MF kstyle6/config/CMakeFiles/klassystyleconfig.dir/klassystyleconfig_autogen/mocs_compilation.cpp.o.d -o kstyle6/config/CMakeFiles/klassystyleconfig.dir/klassystyleconfig_autogen/mocs_compilation.cpp.o -c /build/source/build/kstyle6/config/klassystyleconfig_autogen/mocs_compilation.cpp
In file included from /build/source/build/kstyle6/config/klassystyleconfig_autogen/EWIEGA46WW/../../../../../kstyle/config/breezestyleconfig.h:10,
                 from /build/source/build/kstyle6/config/klassystyleconfig_autogen/EWIEGA46WW/moc_breezestyleconfig.cpp:9,
                 from /build/source/build/kstyle6/config/klassystyleconfig_autogen/mocs_compilation.cpp:2:
/build/source/libbreezecommon/breeze.h:15:10: fatal error: breezesettings.h: No such file or directory
   15 | #include &quot;breezesettings.h&quot;
      |          ^~~~~~~~~~~~~~~~~~
compilation terminated.
[12/138] Building CXX object kstyle6/config/CMakeFiles/klassystyleconfig.dir/breezestyleconfig.cpp.o
FAILED: [code=1] kstyle6/config/CMakeFiles/klassystyleconfig.dir/breezestyleconfig.cpp.o
/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ -DKCOREADDONS_LIB -DKLASSY_GIT_MASTER=0 -DKLASSY_VERSION=\&quot;6.5.3\&quot; -DKPLUGINFACTORY_PLUGIN_CLASS_INTERNAL_NAME=klassystyleconfig_factory -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_QMLINTEGRATION_LIB -DQT_QML_LIB -DQT_WIDGETS_LIB -DTRANSLATION_DOMAIN=\&quot;klassy_style_config\&quot; -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -Dklassystyleconfig_EXPORTS -I/build/source/build/kstyle6/config -I/build/source/kstyle/config -I/build/source/build/kstyle6/config/klassystyleconfig_autogen/include -I/build/source/kstyle/animations -I/build/source/kstyle/debug -I/build/source/libbreezecommon -I/build/source/build/libbreezecommon6 -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/mkspecs/linux-g++ -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtWidgets -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtDBus -isystem /nix/store/80i8cngma2i9bvmklw1fw0qgwy66pgsd-kcoreaddons-6.25.0-dev/include/KF6/KCoreAddons -isystem /nix/store/31hyig8cppbfg60vl5gslifvdfz7fc1c-kconfig-6.25.0-dev/include/KF6/KConfig -isystem /nix/store/31hyig8cppbfg60vl5gslifvdfz7fc1c-kconfig-6.25.0-dev/include/KF6/KConfigCore -isystem /nix/store/nqd0hjnzhiwiq1ldsb8pxyypahhz27p0-kconfigwidgets-6.25.0-dev/include/KF6/KConfigWidgets -isystem /nix/store/4d9fmz8glh4zdniwag3wfc93l9s42f64-kwidgetsaddons-6.25.0-dev/include/KF6/KWidgetsAddons -isystem /nix/store/31hyig8cppbfg60vl5gslifvdfz7fc1c-kconfig-6.25.0-dev/include/KF6/KConfigGui -isystem /nix/store/xl0yxmg5133gplghgaj0d2wvhms8id13-kcolorscheme-6.25.0-dev/include/KF6/KColorScheme -isystem /nix/store/4qm49jn18vrm8fzabyz248nnn871dk2y-ki18n-6.25.0-dev/include/KF6/KI18n -isystem /nix/store/y61mcazkhmxblibvzcb6hs128z7rmd2f-kcmutils-6.25.0-dev/include/KF6/KCMUtils -isystem /nix/store/y61mcazkhmxblibvzcb6hs128z7rmd2f-kcmutils-6.25.0-dev/include/KF6/KCMUtilsQuick -isystem /nix/store/lwa1k7ni8d4ljj44mzzlagk4qnngrsr8-qtdeclarative-6.11.0/include/QtQml -isystem /nix/store/lwa1k7ni8d4ljj44mzzlagk4qnngrsr8-qtdeclarative-6.11.0/include/QtQmlIntegration -isystem /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtNetwork -isystem /nix/store/y61mcazkhmxblibvzcb6hs128z7rmd2f-kcmutils-6.25.0-dev/include/KF6/KCMUtilsCore -fno-operator-names -fno-exceptions -Wall -Wextra -Wcast-align -Wchar-subscripts -Wformat-security -Wno-long-long -Wpointer-arith -Wundef -Wnon-virtual-dtor -Woverloaded-virtual -Werror=return-type -Werror=init-self -Wvla -Wdate-time -Wsuggest-override -Wlogical-op -fdiagnostics-color=always -O3 -DNDEBUG -std=gnu++20 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -fPIC -MD -MT kstyle6/config/CMakeFiles/klassystyleconfig.dir/breezestyleconfig.cpp.o -MF kstyle6/config/CMakeFiles/klassystyleconfig.dir/breezestyleconfig.cpp.o.d -o kstyle6/config/CMakeFiles/klassystyleconfig.dir/breezestyleconfig.cpp.o -c /build/source/kstyle/config/breezestyleconfig.cpp
In file included from /build/source/kstyle/config/breezestyleconfig.h:10,
                 from /build/source/kstyle/config/breezestyleconfig.cpp:8:
/build/source/libbreezecommon/breeze.h:15:10: fatal error: breezesettings.h: No such file or directory
   15 | #include &quot;breezesettings.h&quot;
      |          ^~~~~~~~~~~~~~~~~~
compilation terminated.
[13/138] Building CXX object kstyle6/config/CMakeFiles/klassystyleconfig.dir/klassystyleconfig_autogen/UYX5XTB5RZ/qrc_klassystyleconfig.cpp.o
[14/138] Building CXX object kstyle6/config/CMakeFiles/klassystyleconfig.dir/breezestyleconfigdata.cpp.o
ninja: build stopped: subcommand failed.</pre>
