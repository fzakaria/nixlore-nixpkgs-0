From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.42.1 -> 3.0.0
Date: Mon, 12 Oct 2026 00:44:22 +0000
Message-ID: <571336.c6115746105@nixpkgs.nixlore.dev>
In-Reply-To: <571336@nixpkgs.nixlore.dev>
References: <571336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571336#issuecomment-6115746105
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571336`
Commit: `19ec5a6ff95c5385604652bcb2b27e826dc9d8a3`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- hyprlandPlugins.imgborders
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprgrass

  ✅ 31 packages built:

- bencher-cli
- easytier
- evcxr
- microfetch
- mold
- mold-unwrapped
- gfold
- pgdog
- terracotta
- universal-android-debloater
- devenv
- hmcl
- hyprland
- hyprmoncfg
- hyperspeedcube
- xdg-desktop-portal-hyprland
- hyprlandPlugins.hy3
- nwg-panel
- grimblast
- hyprlandPlugins.hypr-dynamic-cursors
- hyprshot
- hyprshade
- hyprshell
- hyprlandPlugins.hyprtasking
- hdrop
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprbars
- caelestia-shell

---

Error logs: `x86_64-linux`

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

hyprlandPlugins.hyprsplit
<pre>  User defined options
    auto_features: enabled
    bindir       : /nix/store/y41z4ba3h5rbbcwvj442xr6dfllkw3q7-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/y41z4ba3h5rbbcwvj442xr6dfllkw3q7-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/y41z4ba3h5rbbcwvj442xr6dfllkw3q7-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/y41z4ba3h5rbbcwvj442xr6dfllkw3q7-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/y41z4ba3h5rbbcwvj442xr6dfllkw3q7-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/y41z4ba3h5rbbcwvj442xr6dfllkw3q7-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/y41z4ba3h5rbbcwvj442xr6dfllkw3q7-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/y41z4ba3h5rbbcwvj442xr6dfllkw3q7-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/y41z4ba3h5rbbcwvj442xr6dfllkw3q7-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/4nsdla28c4177ssp0hlyv5l2yzj8wcba-ninja-1.13.2/bin/ninja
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
