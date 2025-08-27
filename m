From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-util: switch from fetchurl to fetchFromGitLab
Date: Wed, 27 Aug 2025 16:51:09 +0000
Message-ID: <435396.c3228982802@nixpkgs.nixlore.dev>
In-Reply-To: <435396@nixpkgs.nixlore.dev>
References: <435396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435396#issuecomment-3228982802
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435396`
Commit: `e30a21aa75f3a45d94297498e6270139019c310b`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- nwg-panel
- nwg-panel.dist
- perl538Packages.PDL
- perl538Packages.PDL.devdoc
- perlPackages.PDL (perl540Packages.PDL)
- perlPackages.PDL.devdoc (perl540Packages.PDL.devdoc)
- x11docker

  :white_check_mark: 293 packages built:

- adapta-gtk-theme
- bottles
- bottles-unwrapped
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- cage
- cagebreak
- cambalache
- casilda
- casilda.dev
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- crowbar
- crowbar.dist
- dwl
- dwl.man
- font-alias (xorg.fontalias)
- font-util (xorg.fontutil)
- gamescope
- gdm
- gdm.debug
- gdm.dev
- gnome-applets
- gnome-browser-connector
- gnome-control-center
- gnome-control-center.debug
- gnome-flashback
- gnome-initial-setup
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshot
- kde-rounded-corners
- kdePackages.dynamic-workspaces
- kdePackages.karousel
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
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
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.qwlroots (qt6Packages.qwlroots)
- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- kdePackages.waylib (qt6Packages.waylib)
- kdePackages.waylib.dev (qt6Packages.waylib.dev)
- labwc
- labwc.doc
- labwc.man
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.qtmir
- lomiri.qtmir.dev
- marble-shell-theme
- mate.mate-gsettings-overrides
- mate.mate-wayland-session
- matrix-gtk-theme
- mir
- mir.dev
- mir_2_15
- mir_2_15.dev
- miracle-wm
- miriway
- mojave-gtk-theme
- monitor
- muffin
- muffin.dev
- muffin.man
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter46 (pantheon.mutter)
- mutter46.debug (pantheon.mutter.debug)
- mutter46.dev (pantheon.mutter.dev)
- mutter46.devdoc (pantheon.mutter.devdoc)
- mutter46.man (pantheon.mutter.man)
- nemu
- nero-umu
- nordic
- nordic.sddm
- nx-libs
- opengamepadui
- pantheon-tweaks
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- perl538Packages.OpenGL
- perl538Packages.OpenGL.devdoc
- perlPackages.OpenGL (perl540Packages.OpenGL)
- perlPackages.OpenGL.devdoc (perl540Packages.OpenGL.devdoc)
- phoc
- phosh
- phosh-mobile-settings
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- python312Packages.pywlroots
- python312Packages.pywlroots.dist
- python312Packages.qtile
- python312Packages.qtile-bonsai
- python312Packages.qtile-bonsai.dist
- python312Packages.qtile-extras
- python312Packages.qtile-extras.dist
- python312Packages.qtile.dist
- python313Packages.pywlroots
- python313Packages.pywlroots.dist
- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python313Packages.qtile.dist
- river
- river.man
- rivercarro
- scenefx
- sway
- sway-contrib.grimshot
- sway-contrib.grimshot.man
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- themechanger
- tigervnc
- tinywl
- tokyonight-gtk-theme
- utterly-nord-plasma
- vimix-gtk-themes
- wayback-x11
- waybox
- wayfire
- wayfirePlugins.firedecor
- wayfirePlugins.focus-request
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wayfire-shadows
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wayfirePlugins.windecor
- wayfirePlugins.wwp-switcher
- waywall
- weston
- wingpanel-indicator-ayatana
- wingpanel-indicator-namarupa
- wio
- wlprop
- wlroots_0_17
- wlroots_0_17.examples
- wlroots_0_18
- wlroots_0_18.examples
- wlroots_0_19
- wlroots_0_19.examples
- x2goclient
- x2goserver
- x3270
- xarcan
- xdg-desktop-portal-hyprland
- xdummy
- xorg.fontadobe100dpi
- xorg.fontadobe75dpi
- xorg.fontadobeutopia100dpi
- xorg.fontadobeutopia75dpi
- xorg.fontadobeutopiatype1
- xorg.fontarabicmisc
- xorg.fontbh100dpi
- xorg.fontbh75dpi
- xorg.fontbhlucidatypewriter100dpi
- xorg.fontbhlucidatypewriter75dpi
- xorg.fontbhttf
- xorg.fontbhtype1
- xorg.fontbitstream100dpi
- xorg.fontbitstream75dpi
- xorg.fontbitstreamspeedo
- xorg.fontbitstreamtype1
- xorg.fontcronyxcyrillic
- xorg.fontcursormisc
- xorg.fontdaewoomisc
- xorg.fontdecmisc
- xorg.fontibmtype1
- xorg.fontisasmisc
- xorg.fontjismisc
- xorg.fontmicromisc
- xorg.fontmisccyrillic
- xorg.fontmiscethiopic
- xorg.fontmiscmeltho
- xorg.fontmiscmisc
- xorg.fontmuttmisc
- xorg.fontschumachermisc
- xorg.fontscreencyrillic
- xorg.fontsonymisc
- xorg.fontsunmisc
- xorg.fontwinitzkicyrillic
- xorg.fontxfree86type1
- xwayland
- xwayland-run
- xwayland-run.man
- xwayland-satellite

---

Error logs: `x86_64-linux`

perl538Packages.PDL
<pre>make[3]: Entering directory '/build/PDL-2.025/Lib/GSL/DIFF'
"/nix/store/g70q7kz9syjikhav3cjfh8hz8d5s2ck1-perl-5.38.2/bin/perl" "-I../../../blib/arch" "-I../../../blib/lib" "-MPDL::PP qw[PDL::GSL::DIFF PDL::GSL::DIFF DIFF]" gsl_diff.pd
cp DIFF.pm ../../../blib/lib/PDL/GSL/DIFF.pm
Running Mkbootstrap for DIFF ()
chmod 644 "DIFF.bs"
"/nix/store/g70q7kz9syjikhav3cjfh8hz8d5s2ck1-perl-5.38.2/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- DIFF.bs ../../../blib/arch/auto/PDL/GSL/DIFF/DIFF.bs 644
"/nix/store/g70q7kz9syjikhav3cjfh8hz8d5s2ck1-perl-5.38.2/bin/perl" "/nix/store/g70q7kz9syjikhav3cjfh8hz8d5s2ck1-perl-5.38.2/lib/perl5/5.38.2/ExtUtils/xsubpp"  -typemap '/nix/store/g70q7kz9syjikhav3cjfh8hz8d5s2ck1-perl-5.38.2/lib/perl5/5.38.2/ExtUtils/typemap' -typemap '/build/PDL-2.025/Basic/Core/typemap.pdl'  DIFF.xs > DIFF.xsc
mv DIFF.xsc DIFF.c
gcc -c  "-I/build/PDL-2.025/Basic/Core"   -I/nix/store/hl8v199q51lg3i9fh157i5zkxl929n1y-gsl-2.8-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -fPIC -O2   -DVERSION=\"2.025\" -DXS_VERSION=\"2.025\" -fPIC "-I/nix/store/g70q7kz9syjikhav3cjfh8hz8d5s2ck1-perl-5.38.2/lib/perl5/5.38.2/x86_64-linux-thread-multi/CORE"   DIFF.c
DIFF.xs: In function 'boot_PDL__GSL__DIFF':
DIFF.xs:3596:7: error: implicit declaration of function 'gsl_set_error_handler_off' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 3596 |       gsl_set_error_handler_off();
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:326: DIFF.o] Error 1
make[3]: Leaving directory '/build/PDL-2.025/Lib/GSL/DIFF'
make[2]: *** [Makefile:468: subdirs] Error 2
make[2]: Leaving directory '/build/PDL-2.025/Lib/GSL'
make[1]: *** [Makefile:504: subdirs] Error 2
make[1]: Leaving directory '/build/PDL-2.025/Lib'
make: *** [Makefile:553: subdirs] Error 2</pre>

perlPackages.PDL
<pre>"/nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/bin/perl" "-I../../../blib/arch" "-I../../../blib/lib" "-MPDL::PP qw[PDL::GSL::DIFF PDL::GSL::DIFF DIFF]" gsl_diff.pd
cp DIFF.pm ../../../blib/lib/PDL/GSL/DIFF.pm
Running Mkbootstrap for DIFF ()
chmod 644 "DIFF.bs"
"/nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- DIFF.bs ../../../blib/arch/auto/PDL/GSL/DIFF/DIFF.bs 644
touch DIFF.xs
"/nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/bin/perl" "/nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/lib/perl5/5.40.0/ExtUtils/xsubpp"  -typemap '/nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/lib/perl5/5.40.0/ExtUtils/typemap' -typemap '/build/PDL-2.025/Basic/Core/typemap.pdl'  DIFF.xs > DIFF.xsc
mv DIFF.xsc DIFF.c
gcc -c  "-I/build/PDL-2.025/Basic/Core"   -I/nix/store/hl8v199q51lg3i9fh157i5zkxl929n1y-gsl-2.8-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -fPIC -O2   -DVERSION=\"2.025\" -DXS_VERSION=\"2.025\" -fPIC "-I/nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/CORE"   DIFF.c
DIFF.xs: In function 'boot_PDL__GSL__DIFF':
DIFF.xs:3596:7: error: implicit declaration of function 'gsl_set_error_handler_off' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 3596 |       gsl_set_error_handler_off();
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:326: DIFF.o] Error 1
make[3]: Leaving directory '/build/PDL-2.025/Lib/GSL/DIFF'
make[2]: *** [Makefile:468: subdirs] Error 2
make[2]: Leaving directory '/build/PDL-2.025/Lib/GSL'
make[1]: *** [Makefile:504: subdirs] Error 2
make[1]: Leaving directory '/build/PDL-2.025/Lib'
make: *** [Makefile:553: subdirs] Error 2</pre>
