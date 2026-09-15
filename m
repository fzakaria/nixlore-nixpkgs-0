From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold-unwrapped: 2.42.0 -> 2.42.1
Date: Tue, 15 Sep 2026 00:44:09 +0000
Message-ID: <563350.c5672931946@nixpkgs.nixlore.dev>
In-Reply-To: <563350@nixpkgs.nixlore.dev>
References: <563350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563350#issuecomment-5672931946
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563350`
Commit: `808fab0f9bf5cce89d189b0af27755dead34ef48`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.imgborders

  ✅ 30 packages built:

- evcxr
- gfold
- bencher-cli
- easytier
- hyperspeedcube
- hyprland
- hyprlandPlugins.hy3
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.hyprfocus
- hyprmoncfg
- hyprshade
- hyprlandPlugins.hyprbars
- mold
- mold-unwrapped
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.csgo-vulkan-fix
- microfetch
- hyprshell
- hyprlandPlugins.hypr-dynamic-cursors
- hdrop
- xdg-desktop-portal-hyprland
- pgdog
- hyprshot
- grimblast
- universal-android-debloater
- nwg-panel
- devenv
- caelestia-shell
- terracotta
- hmcl

---

Error logs: `x86_64-linux`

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
<pre>    libexecdir   : /nix/store/32ssbi08gjnx17i9g27x902p384wdkk8-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/32ssbi08gjnx17i9g27x902p384wdkk8-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/32ssbi08gjnx17i9g27x902p384wdkk8-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/32ssbi08gjnx17i9g27x902p384wdkk8-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/32ssbi08gjnx17i9g27x902p384wdkk8-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/r8a159fqvj0mpczq0dq8d3dwdd2rsz8c-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/n6y95k16jmf8aywxn94zmm2c2fpsf463-hyprland-0.56.2-dev/include -I/nix/store/n6y95k16jmf8aywxn94zmm2c2fpsf463-hyprland-0.56.2-dev/include/hyprland/protocols -I/nix/store/n6y95k16jmf8aywxn94zmm2c2fpsf463-hyprland-0.56.2-dev/include/hyprland -I/nix/store/n6y95k16jmf8aywxn94zmm2c2fpsf463-hyprland-0.56.2-dev/include/hyprland/src -I/nix/store/fbnfaw7fi6q8cv0276q8ar5vcq75yhgr-aquamarine-0.15.0-dev/include -I/nix/store/hlps355mbc778zpsd36hm52lvcg4b8p5-cairo-1.18.4-dev/include/cairo -I/nix/store/xa5glgq2k665cnhn8qmslcfq4rw71ja8-freetype-2.14.3-dev/include/freetype2 -I/nix/store/xa5glgq2k665cnhn8qmslcfq4rw71ja8-freetype-2.14.3-dev/include -I/nix/store/v19083s3pgrsmcd1v105yyk1h5zmz0ra-libxcb-1.17.0-dev/include -I/nix/store/n5f4mv7wbgnm3l68cqlaily855fwx15j-hyprcursor-0.1.13-dev/include -I/nix/store/y2vw9zidf8vlpnc3irapr6vslddiqg2v-hyprgraphics-0.5.1-dev/include -I/nix/store/iya9a8xwdq2zdib526bx359iim4kylq9-hyprlang-0.6.8-dev/include -I/nix/store/z27wkkfkdgph7jpmc0hy9qaxfsqzvqqj-hyprutils-0.14.2-dev/include -I/nix/store/lr83fac9a1fhd2r78bwxcqyhf0xlqlf5-libglvnd-1.7.0-dev/include -I/nix/store/0589w6f4izrlcrxwjqhdmcx051ah3p6k-libdrm-2.4.134-dev/include -I/nix/store/0589w6f4izrlcrxwjqhdmcx051ah3p6k-libdrm-2.4.134-dev/include/libdrm -I/nix/store/8pnj5nicsy1aj12bsyc2di7mmivvxnkm-libinput-1.31.3-dev/include -I/nix/store/xwixks9ysshzqiy1q11nf1ywrck80zmg-libxkbcommon-1.13.2-dev/include -I/nix/store/4vv8w9x9ra7i5ibfi8snl0z5hasiczmy-wayland-1.26.0-dev/include -I/nix/store/minimdjgx89pcqwbigpgjjyvklksd28r-libxcb-errors-1.0.1-dev/include -I/nix/store/a28q59pfiyyld2912mrnrvvd0xd14526-libxcb-wm-0.4.2-dev/include -I/nix/store/4sxs1pdkjz80smcbra403njkygiy0igy-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
../src/main.cpp:20:10: fatal error: hyprland/src/helpers/Monitor.hpp: No such file or directory
   20 | #include &lt;hyprland/src/helpers/Monitor.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
ninja: build stopped: subcommand failed.</pre>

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

hyprlandPlugins.imgborders
<pre>      |                                            ^~~~~~~~~
/build/source/ImgBorder.cpp:204:44: error: narrowing conversion of &#x27;10497&#x27; from &#x27;int&#x27; to &#x27;uint8_t&#x27; {aka &#x27;unsigned char&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  204 |                                   .wrapX = GL_REPEAT,
      |                                            ^~~~~~~~~
/build/source/ImgBorder.cpp:215:44: error: narrowing conversion of &#x27;10497&#x27; from &#x27;int&#x27; to &#x27;uint8_t&#x27; {aka &#x27;unsigned char&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  215 |                                   .wrapX = GL_REPEAT,
      |                                            ^~~~~~~~~
/build/source/main.cpp: In function &#x27;PLUGIN_DESCRIPTION_INFO pluginInit(void*)&#x27;:
/build/source/main.cpp:133:33: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_windows&#x27;
  133 |   for (auto &amp;w : g_pCompositor-&gt;m_windows) {
      |                                 ^~~~~~~~~
/build/source/main.cpp: In function &#x27;void pluginExit()&#x27;:
/build/source/main.cpp:147:33: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_monitors&#x27;
  147 |   for (auto &amp;m : g_pCompositor-&gt;m_monitors)
      |                                 ^~~~~~~~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/imgborders.dir/build.make:135: CMakeFiles/imgborders.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
