From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 24.1.14 -> 24.1.15
Date: Wed, 11 Nov 2026 01:17:35 +0000
Message-ID: <586426.c6784093331@nixpkgs.nixlore.dev>
In-Reply-To: <586426@nixpkgs.nixlore.dev>
References: <586426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586426#issuecomment-6784093331
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586426`
Commit: `a8a00548d10a71dad60d3c080ccf83c5b0a94d62`

---
### `x86_64-linux`

  ❌ 10 packages failed to build:

- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.hyprspace
- hyprlandPlugins.imgborders
- houdini
- river-channel
- rhine
- pinnacle

  ✅ 165 packages built:

- cage
- casilda
- cagebreak
- budgie-desktop
- budgie-analogue-clock-applet
- cambalache
- budgie-desktop-with-plugins
- dwl
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- cow
- gamescope
- budgie-gsettings-overrides
- budgie-control-center
- gnome-shell
- gnome-session
- adapta-gtk-theme
- gnome.nixos-gsettings-overrides
- hyprland
- hdrop
- gnome-tweaks
- gnome-browser-connector
- gnome-control-center
- gnomeExtensions.easyScreenCast
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.borders-plus-plus
- hyprshade
- hyprmoncfg
- hyprlandPlugins.hypr-darkwindow
- grimblast
- hyprlandPlugins.csgo-vulkan-fix
- gnomeExtensions.gsconnect
- hyprshell
- hyprlandPlugins.hy3
- hyprshot
- cinnamon
- cinnamon-screensaver
- kdePackages.kwin
- kde-rounded-corners
- kdePackages.krohnkite
- cinnamon-gsettings-overrides
- kdePackages.dynamic-workspaces
- kdePackages.kzones
- kdePackages.karousel
- caelestia-shell
- kara
- kdePackages.plasma-login-manager
- kdePackages.bluedevil
- kdePackages.plasma-pa
- kdePackages.xdg-desktop-portal-kde
- kdePackages.print-manager
- kdePackages.plasma-bigscreen
- kdePackages.plasma-browser-integration
- kwin-script-geometry-change
- kdePackages.plasma-workspace
- kdePackages.koi
- mango
- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- marble-shell-theme
- labwc
- kdePackages.kinfocenter
- kdePackages.powerdevil
- muffin
- mutter
- kdePackages.plasma-desktop
- kdePackages.kdeplasma-addons
- noctalia-greeter
- kdePackages.plasma-setup
- mir
- miriway
- kdePackages.plasma-mobile
- mutter48 (pantheon.mutter)
- pantheon.elementary-gsettings-schemas
- miracle-wm
- mir_2_15
- pantheon.elementary-shortcut-overlay
- pantheon.gala
- pantheon.elementary-monitor
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-mouse-touchpad
- nordic
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-power
- pantheon.wingpanel
- pantheon.switchboard-plug-security-privacy
- lomiri.qtmir
- pantheon-tweaks
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.wingpanel-indicator-network
- opengamepadui
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-indicator-nightlight
- manga-cli
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-datetime
- phoc
- pantheon.switchboard-with-plugs
- plasma-panel-spacer-extended
- plasma-panel-colorizer
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
- phosh
- phrog
- phosh-mobile-settings
- river
- river-classic
- scenefx
- rivercarro
- python314Packages.qtile
- sway
- python314Packages.qtile-bonsai
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- python314Packages.qtile-extras
- tinywl
- tokyonight-gtk-theme
- sway-contrib.grimshot
- umbriel
- themechanger
- utterly-nord-plasma
- wayback-x11
- waybox
- selinux-sandbox (selinuxPackages.selinux-sandbox)
- wayfire
- wayfirePlugins.wf-shell
- wayfirePlugins.wayfire-plugins-extra
- weston
- wayfirePlugins.wcm
- wio
- wlroots_0_19
- wlroots_0_20
- wayfire-with-plugins
- xwayland
- waywall
- xwayland-satellite
- zathura (zathuraPkgs.zathuraWrapper, zathura_mupdf)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- xwayland-run
- zathuraPkgs.zathura_ps
- wlprop
- wingpanel-indicator-namarupa
- wayvr
- zathuraPkgs.zathura_pdf_poppler
- zathura_poppler
- lomiri.lomiri
- lomiri.lomiri-session
- nwg-panel
- x11docker
- python313Packages.qtile
- python313Packages.qtile-extras
- python313Packages.qtile-bonsai
- bottles-unwrapped
- nero-umu
- bottles

---

Error logs: `x86_64-linux`

hyprlandPlugins.hypr-dynamic-cursors
<pre>      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/1lwpi188v97dxrx4sk40kr465b1pdz7p-hyprutils-0.14.3-dev/include/hyprutils/memory/UniquePtr.hpp:166:34: error: invalid new-expression of abstract class type &#x27;CCursorPassElement&#x27;
  166 |         return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from src/cursor.cpp:31:
src/render/CursorPassElement.hpp:7:7: note: because the following virtual functions are pure within &#x27;CCursorPassElement&#x27;:
    7 | class CCursorPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~
In file included from /nix/store/vxncgks5g3hvwsw532az6kqs2mfmy6q9-hyprland-0.57.2-dev/include/hyprland/src/render/pass/Pass.hpp:4,
                 from /nix/store/vxncgks5g3hvwsw532az6kqs2mfmy6q9-hyprland-0.57.2-dev/include/hyprland/src/render/OpenGL.hpp:27,
                 from src/cursor.cpp:7:
  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/vxncgks5g3hvwsw532az6kqs2mfmy6q9-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/vxncgks5g3hvwsw532az6kqs2mfmy6q9-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
make: *** [Makefile:26: out/cursor.o] Error 1</pre>

hyprlandPlugins.hyprgrass
<pre>            |              ^~~~~~~~~~~~~
      • candidate expects 4 arguments, 3 provided
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchDown(ITouch::SDownEvent)&#x27;:
../src/TouchVisualizer.cpp:66:20: error: &#x27;class CCompositor&#x27; has no member named &#x27;scheduleFrameForMonitor&#x27;
   66 |     g_pCompositor-&gt;scheduleFrameForMonitor(mon);
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchUp(ITouch::SUpEvent)&#x27;:
../src/TouchVisualizer.cpp:72:20: error: &#x27;class CCompositor&#x27; has no member named &#x27;scheduleFrameForMonitor&#x27;
   72 |     g_pCompositor-&gt;scheduleFrameForMonitor(Desktop::focusState()-&gt;monitor());
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchMotion(ITouch::SMotionEvent)&#x27;:
../src/TouchVisualizer.cpp:78:20: error: &#x27;class CCompositor&#x27; has no member named &#x27;scheduleFrameForMonitor&#x27;
   78 |     g_pCompositor-&gt;scheduleFrameForMonitor(mon);
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
[12/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
../src/gestures/test/test.cpp: In function &#x27;void ProcessEvent(CMockGestureManager&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/test/test.cpp:93:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   93 |     switch (ev.type) {
      |            ^
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprsplit
<pre>  User defined options
    auto_features: enabled
    bindir       : /nix/store/v3b6fdcmg663a4y737ysi4zjgzsxzi2g-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/v3b6fdcmg663a4y737ysi4zjgzsxzi2g-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/v3b6fdcmg663a4y737ysi4zjgzsxzi2g-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/v3b6fdcmg663a4y737ysi4zjgzsxzi2g-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/v3b6fdcmg663a4y737ysi4zjgzsxzi2g-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/v3b6fdcmg663a4y737ysi4zjgzsxzi2g-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/v3b6fdcmg663a4y737ysi4zjgzsxzi2g-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/v3b6fdcmg663a4y737ysi4zjgzsxzi2g-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/v3b6fdcmg663a4y737ysi4zjgzsxzi2g-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/qkf85h13rwxf7yyjgqnlz4fipphwv0jy-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16
ninja: error: &#x27;build/meson-private/sanity_check_for_cpp.cpp&#x27;, needed by &#x27;libhyprsplit.so.p/meson-generated_.._build_meson-private_sanity_check_for_cpp.cpp.o&#x27;, missing and no known rule to make it</pre>

hyprlandPlugins.hyprtasking
<pre>../src/layout/grid.cpp:576:75: error: &#x27;class State::Workspace::CQuery&#x27; has no member named &#x27;id&#x27;
  576 |         render_workspace_at_box(monitor, State::workspaceState()-&gt;query().id(ws_id).run(), time, ws_layout.box);
      |                                                                           ^~
../src/layout/grid.cpp:578:25: error: &#x27;overview_layout&#x27; was not declared in this scope; did you mean &#x27;build_overview_layout&#x27;?
  578 |     if (const auto it = overview_layout.find(start_workspace-&gt;m_id);
      |                         ^~~~~~~~~~~~~~~
      |                         build_overview_layout
../src/layout/grid.cpp:578:63: error: &#x27;Workspace::WorkspaceID Workspace::CHLWorkspace::m_id&#x27; is private within this context
  578 |     if (const auto it = overview_layout.find(start_workspace-&gt;m_id);
      |                                                               ^~~~
/nix/store/vxncgks5g3hvwsw532az6kqs2mfmy6q9-hyprland-0.57.2-dev/include/hyprland/src/workspace/HLWorkspace.hpp:90:38: note: declared private here
   90 |         WorkspaceID                  m_id;
      |                                      ^~~~
../src/layout/grid.cpp:586:22: error: &#x27;bool Workspace::CHLWorkspace::m_visible&#x27; is private within this context
  586 |     start_workspace-&gt;m_visible = true;
      |                      ^~~~~~~~~
/nix/store/vxncgks5g3hvwsw532az6kqs2mfmy6q9-hyprland-0.57.2-dev/include/hyprland/src/workspace/HLWorkspace.hpp:87:38: note: declared private here
   87 |         bool                         m_visible    = false;
      |                                      ^~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprspace
<pre>In file included from src/Layout.cpp:2:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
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
src/main.cpp:8:10: fatal error: hyprland/src/desktop/view/Window.hpp: No such file or directory
    8 | #include &lt;hyprland/src/desktop/view/Window.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:9: all] Error 1</pre>

hyprlandPlugins.imgborders
<pre>      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/1lwpi188v97dxrx4sk40kr465b1pdz7p-hyprutils-0.14.3-dev/include/hyprutils/memory/UniquePtr.hpp:166:34: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  166 |         return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/ImgBorderPassElement.hpp:12:7: note: because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   12 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorderPassElement.hpp:4:
  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/vxncgks5g3hvwsw532az6kqs2mfmy6q9-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/vxncgks5g3hvwsw532az6kqs2mfmy6q9-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:93: CMakeFiles/imgborders.dir/ImgBorderPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
