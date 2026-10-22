From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glaze: 8.4.0 -> 9.0.0
Date: Thu, 22 Oct 2026 20:08:45 +0000
Message-ID: <576426.c6350207199@nixpkgs.nixlore.dev>
In-Reply-To: <576426@nixpkgs.nixlore.dev>
References: <576426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576426#issuecomment-6350207199
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576426`
Commit: `18089db89b90113afb7f6a1a3246a7a0c46fb3d5`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit

  :white_check_mark: 31 packages built:

- caelestia-shell
- contour
- contour.terminfo
- glaze
- grimblast
- hdrop
- hyprland
- hyprland.debug
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders
- hyprmoncfg
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- hyprshutdown
- nwg-panel
- nwg-panel.dist
- termbench-pro
- vicinae
- xdg-desktop-portal-hyprland
- xdg-desktop-portal-hyprland.debug

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprgrass
<pre>../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchDown(ITouch::SDownEvent)&#x27;:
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
[10/15] Compiling C++ object src/libhyprgrass.so.p/ShimTrackpadGestures.cpp.o
[11/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
../src/gestures/test/test.cpp: In function &#x27;void ProcessEvent(CMockGestureManager&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/test/test.cpp:93:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   93 |     switch (ev.type) {
      |            ^
[12/15] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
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
<pre>  User defined options
    auto_features: enabled
    bindir       : /nix/store/k9dnp66i81i0pcvapliyll6kx6lxnljh-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/k9dnp66i81i0pcvapliyll6kx6lxnljh-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/k9dnp66i81i0pcvapliyll6kx6lxnljh-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/k9dnp66i81i0pcvapliyll6kx6lxnljh-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/k9dnp66i81i0pcvapliyll6kx6lxnljh-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/k9dnp66i81i0pcvapliyll6kx6lxnljh-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/k9dnp66i81i0pcvapliyll6kx6lxnljh-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/k9dnp66i81i0pcvapliyll6kx6lxnljh-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/k9dnp66i81i0pcvapliyll6kx6lxnljh-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/nyjr5b3ib747yls4n9jq5ijr6wqg6wdc-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j12
ninja: error: &#x27;build/meson-private/sanity_check_for_cpp.cpp&#x27;, needed by &#x27;libhyprsplit.so.p/meson-generated_.._build_meson-private_sanity_check_for_cpp.cpp.o&#x27;, missing and no known rule to make it</pre>
