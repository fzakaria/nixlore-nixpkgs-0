From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-hyprland: 1.4.1 -> 1.5.0
Date: Wed, 28 Oct 2026 12:59:01 +0000
Message-ID: <580005.c6469603693@nixpkgs.nixlore.dev>
In-Reply-To: <580005@nixpkgs.nixlore.dev>
References: <580005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580005#issuecomment-6469603693
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580005`
Commit: `1b4b92c3af3ec1bff53c1a91d8db6d20a9a54b6a`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprgrass

  ✅ 22 packages built:

- hyprland-protocols
- hypridle
- hyprland
- hyprlandPlugins.hy3
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders
- grimblast
- hyprshade
- caelestia-shell
- hyprshot
- hyprsunset
- hyprmoncfg
- hyprlandPlugins.hyprfocus
- nwg-panel
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.borders-plus-plus
- xdg-desktop-portal-hyprland
- hdrop
- hyprshell
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hypr-darkwindow

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprsplit
<pre>  User defined options
    auto_features: enabled
    bindir       : /nix/store/j0d2y8dvh74ynvvdfkx40z7w4qkrcnzj-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/j0d2y8dvh74ynvvdfkx40z7w4qkrcnzj-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/j0d2y8dvh74ynvvdfkx40z7w4qkrcnzj-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/j0d2y8dvh74ynvvdfkx40z7w4qkrcnzj-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/j0d2y8dvh74ynvvdfkx40z7w4qkrcnzj-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/j0d2y8dvh74ynvvdfkx40z7w4qkrcnzj-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/j0d2y8dvh74ynvvdfkx40z7w4qkrcnzj-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/j0d2y8dvh74ynvvdfkx40z7w4qkrcnzj-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/j0d2y8dvh74ynvvdfkx40z7w4qkrcnzj-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/nyjr5b3ib747yls4n9jq5ijr6wqg6wdc-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32
ninja: error: &#x27;build/meson-private/sanity_check_for_cpp.cpp&#x27;, needed by &#x27;libhyprsplit.so.p/meson-generated_.._build_meson-private_sanity_check_for_cpp.cpp.o&#x27;, missing and no known rule to make it</pre>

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
