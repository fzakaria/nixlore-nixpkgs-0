From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] egl-{wayland,gbm,x11}: update
Date: Fri, 04 Sep 2026 19:14:04 +0000
Message-ID: <559965.c5545338845@nixpkgs.nixlore.dev>
In-Reply-To: <559965@nixpkgs.nixlore.dev>
References: <559965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559965#issuecomment-5545338845
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559965`
Commit: `dcb02bdec9920255a4b211d47429f24ecaba7591`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 163 packages built:

- adapta-gtk-theme
- bottles
- bottles-unwrapped
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- caelestia-shell
- cage
- cagebreak
- cambalache
- casilda
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- dwl
- edopro
- egl-gbm
- egl-wayland
- egl-x11
- gamescope
- gnome-browser-connector
- gnome-control-center
- gnome-session
- gnome-shell
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprmoncfg
- hyprshade
- hyprshell
- hyprshot
- kara
- kde-rounded-corners
- kdePackages.bluedevil
- kdePackages.dynamic-workspaces
- kdePackages.karousel
- kdePackages.kdeplasma-addons
- kdePackages.kinfocenter
- kdePackages.koi
- kdePackages.krohnkite
- kdePackages.kwin
- kdePackages.kwin-x11
- kdePackages.kzones
- kdePackages.plasma-bigscreen
- kdePackages.plasma-browser-integration
- kdePackages.plasma-desktop
- kdePackages.plasma-login-manager
- kdePackages.plasma-mobile
- kdePackages.plasma-pa
- kdePackages.plasma-setup
- kdePackages.plasma-workspace
- kdePackages.powerdevil
- kdePackages.print-manager
- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- kdePackages.xdg-desktop-portal-kde
- kwin-script-geometry-change
- labwc
- linux-wallpaperengine
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.qtmir
- mango
- marble-shell-theme
- mir
- mir_2_15
- miracle-wm
- miriway
- mpvpaper
- muffin
- mutter
- mutter48 (pantheon.mutter)
- nero-umu
- noctalia-greeter
- nordic
- nwg-panel
- opengamepadui
- pantheon-tweaks
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-monitor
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
- phoc
- phosh
- phosh-mobile-settings
- pinnacle
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-extras
- python314Packages.qtile
- python314Packages.qtile-bonsai
- python314Packages.qtile-extras
- river
- river-classic
- rivercarro
- scenefx
- selinux-sandbox (selinuxPackages.selinux-sandbox)
- sway
- sway-contrib.grimshot
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- themechanger
- tinywl
- umbriel
- utterly-nord-plasma
- wayback-x11
- waybox
- wayfire
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wayvr
- waywall
- weston
- wiliwili
- wingpanel-indicator-namarupa
- wio
- wlprop
- wlroots_0_19
- wlroots_0_20
- x11docker
- xdg-desktop-portal-hyprland
- xwayland
- xwayland-run
- xwayland-satellite

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprgrass
<pre>      |          ^~~~~~~~~~~~~~~~~
../src/gestures/Actions.cpp: In member function &#x27;virtual wf::touch::action_status_t LongPress::update_state(const wf::touch::gesture_state_t&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/Actions.cpp:80:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   80 |     switch (event.type) {
      |            ^
[5/15] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
FAILED: [code=1] src/gestures/libgestures.a.p/Gestures.cpp.o
g++ -Isrc/gestures/libgestures.a.p -Isrc/gestures -I../src/gestures -I/nix/store/90yqm1498b2svvm3g93ff6carafnisjs-wf-touch-0-unstable-2026-07-18-dev/include -I/nix/store/f1w19ylqa310s89z6cq3pxs7kllmqwjk-glm-1.0.3/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -Wimplicit-fallthrough -Wall -fPIC -MD -MQ src/gestures/libgestures.a.p/Gestures.cpp.o -MF src/gestures/libgestures.a.p/Gestures.cpp.o.d -o src/gestures/libgestures.a.p/Gestures.cpp.o -c ../src/gestures/Gestures.cpp
In file included from ../src/gestures/Gestures.cpp:2:
../src/gestures/Actions.hpp:143:10: error: &#x27;bool PinchAction::exceeds_tolerance(const wf::touch::gesture_state_t&amp;)&#x27; marked &#x27;override&#x27;, but does not override
  143 |     bool exceeds_tolerance(const wf::touch::gesture_state_t&amp; state) override;
      |          ^~~~~~~~~~~~~~~~~
[6/15] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[7/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
../src/gestures/test/test.cpp: In function &#x27;void ProcessEvent(CMockGestureManager&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/test/test.cpp:93:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   93 |     switch (ev.type) {
      |            ^
[8/15] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprspace
<pre>src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Overview.cpp:2:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Render.cpp:2:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.cpp:12:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:9: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>    libexecdir   : /nix/store/0j6jd57b1zmxg2538xpmw1lfmdplv7qk-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/0j6jd57b1zmxg2538xpmw1lfmdplv7qk-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/0j6jd57b1zmxg2538xpmw1lfmdplv7qk-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/0j6jd57b1zmxg2538xpmw1lfmdplv7qk-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/0j6jd57b1zmxg2538xpmw1lfmdplv7qk-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/6ji6bq0si2j8ibdrxqgcmh1cw0wmdiyk-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j5
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/075bb3zwav1kyfj9x815zw2nhj5qyyg1-hyprland-0.56.2-dev/include -I/nix/store/075bb3zwav1kyfj9x815zw2nhj5qyyg1-hyprland-0.56.2-dev/include/hyprland/protocols -I/nix/store/075bb3zwav1kyfj9x815zw2nhj5qyyg1-hyprland-0.56.2-dev/include/hyprland -I/nix/store/075bb3zwav1kyfj9x815zw2nhj5qyyg1-hyprland-0.56.2-dev/include/hyprland/src -I/nix/store/al6pvaq1nm2rxsyalp0w9hd2hc5d9aya-aquamarine-0.15.0-dev/include -I/nix/store/j8aysi64y93f62rxvf3x2i0h1l299h28-cairo-1.18.4-dev/include/cairo -I/nix/store/z203ci88037mkq16c1kn8gy518m3ab1y-freetype-2.14.3-dev/include/freetype2 -I/nix/store/z203ci88037mkq16c1kn8gy518m3ab1y-freetype-2.14.3-dev/include -I/nix/store/b3wyx65651qsp5v73kiyljnv5hr4dgv3-libxcb-1.17.0-dev/include -I/nix/store/944ami1isazy811dnd85m2brq85c82xi-hyprcursor-0.1.13-dev/include -I/nix/store/w1y8h9rxkryxv9m0wy443qsi7y0854zj-hyprgraphics-0.5.1-dev/include -I/nix/store/bhx863rwnxmz5l2rlyszvdpmwdj4zgzk-hyprlang-0.6.8-dev/include -I/nix/store/6hi8sbjz4zgra4n0m05cd4h720lpw4nx-hyprutils-0.14.1-dev/include -I/nix/store/knyasnbdxksxz6ilfygnrwa08m9n35m7-libglvnd-1.7.0-dev/include -I/nix/store/p3s3wkz0s0xkgxnrn7x99w1bl6hd8283-libdrm-2.4.134-dev/include -I/nix/store/p3s3wkz0s0xkgxnrn7x99w1bl6hd8283-libdrm-2.4.134-dev/include/libdrm -I/nix/store/ghf184l1525ks9h8dm3nsqpnw1wnq6ws-libinput-1.31.3-dev/include -I/nix/store/1sqzajgcm7nk3knr8y2ygdxgsicrh72x-libxkbcommon-1.13.2-dev/include -I/nix/store/7svfxf5fpqsn4jjf8r044f65a030f40x-wayland-1.26.0-dev/include -I/nix/store/rjviwszh4n0kczi341l831gv2jdwzp27-libxcb-errors-1.0.1-dev/include -I/nix/store/ippn7bi1byv6jymj9pqdq4ldgjpwgdd3-libxcb-wm-0.4.2-dev/include -I/nix/store/8kmh5aaiadz1vfv1nal7vf3x41b2l92j-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
../src/main.cpp:20:10: fatal error: hyprland/src/helpers/Monitor.hpp: No such file or directory
   20 | #include &lt;hyprland/src/helpers/Monitor.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>                 from /build/source/ImgBorder.hpp:3,
                 from /build/source/ImgBorder.cpp:1:
/build/source/ImgBorder.cpp: In member function &#x27;void CImgBorder::drawPass(PHLMONITOR, const float&amp;)&#x27;:
/build/source/ImgBorder.cpp:176:44: error: narrowing conversion of &#x27;10497&#x27; from &#x27;int&#x27; to &#x27;uint8_t&#x27; {aka &#x27;unsigned char&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  176 |                                   .wrapX = GL_REPEAT,
      |                                            ^~~~~~~~~
/build/source/ImgBorder.cpp:188:44: error: narrowing conversion of &#x27;10497&#x27; from &#x27;int&#x27; to &#x27;uint8_t&#x27; {aka &#x27;unsigned char&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  188 |                                   .wrapX = GL_REPEAT,
      |                                            ^~~~~~~~~
/build/source/ImgBorder.cpp:204:44: error: narrowing conversion of &#x27;10497&#x27; from &#x27;int&#x27; to &#x27;uint8_t&#x27; {aka &#x27;unsigned char&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  204 |                                   .wrapX = GL_REPEAT,
      |                                            ^~~~~~~~~
/build/source/ImgBorder.cpp:215:44: error: narrowing conversion of &#x27;10497&#x27; from &#x27;int&#x27; to &#x27;uint8_t&#x27; {aka &#x27;unsigned char&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  215 |                                   .wrapX = GL_REPEAT,
      |                                            ^~~~~~~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:135: CMakeFiles/imgborders.dir/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
