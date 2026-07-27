From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquamarine: 0.13.0 -> 0.14.0
Date: Mon, 27 Jul 2026 19:17:59 +0000
Message-ID: <546390.c5095722046@nixpkgs.nixlore.dev>
In-Reply-To: <546390@nixpkgs.nixlore.dev>
References: <546390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546390#issuecomment-5095722046
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546390`
Commit: `8c4bb4e35cadb47f3499c977ee8e2ae7b6d250d3`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 21 packages built:

- aquamarine
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlauncher
- hyprmoncfg
- hyprpaper
- hyprpwcenter
- hyprshade
- hyprshell
- hyprshot
- hyprshutdown
- hyprtoolkit
- nwg-panel
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.hypr-dynamic-cursors
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/dw861z6yjdh009mla12ayy0lmplckml3-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/c9mv5v53f7vy3wd00ah0f77k509mzmn7-bash-5.3p15/bin/bash
g++ -Wall -fPIC -std=c++26 -g -I/nix/store/m7d0nxdgh85ym1mp948lg242qni0vasb-hyprland-0.56.0-dev/include -I/nix/store/m7d0nxdgh85ym1mp948lg242qni0vasb-hyprland-0.56.0-dev/include/hyprland/protocols -I/nix/store/m7d0nxdgh85ym1mp948lg242qni0vasb-hyprland-0.56.0-dev/include/hyprland -I/nix/store/m7d0nxdgh85ym1mp948lg242qni0vasb-hyprland-0.56.0-dev/include/hyprland/src -I/nix/store/m7d0nxdgh85ym1mp948lg242qni0vasb-hyprland-0.56.0-dev/include/hyprland/src -I/nix/store/sky4fii2rx1klckr1mcpghk97r4d3b6s-aquamarine-0.14.0-dev/include -I/nix/store/3h6xnv0614bd6q4x57sjlrxy0hhshkkg-cairo-1.18.4-dev/include/cairo -I/nix/store/qmajm5vxiwziaw4d34d5mwiy39d65wj4-freetype-2.14.3-dev/include/freetype2 -I/nix/store/qmajm5vxiwziaw4d34d5mwiy39d65wj4-freetype-2.14.3-dev/include -I/nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/include/pixman-1 -I/nix/store/7w2z7kbvifnwg57divcmygmysqwa59s2-libxcb-1.17.0-dev/include -I/nix/store/i9ri3yzm7dkm9pmmp9qm8d3bnrv3fv3n-hyprcursor-0.1.13-dev/include -I/nix/store/8b6dqm43x2hnjvsffqxfswj0a6cirwws-hyprgraphics-0.5.1-dev/include -I/nix/store/y2gj3qdrqrxgcp9csw059nybkdglzfp6-hyprlang-0.6.8-dev/include -I/nix/store/k9disp2f6j4jf043s7rzlm74hb34qhx5-hyprutils-0.14.0-dev/include -I/nix/store/gmjap7779bi62jq6gfnbc6qmhg3kzvps-libglvnd-1.7.0-dev/include -I/nix/store/7syv288j5rzlm6rzrl29h2skdakb82zf-libdrm-2.4.134-dev/include -I/nix/store/7syv288j5rzlm6rzrl29h2skdakb82zf-libdrm-2.4.134-dev/include/libdrm -I/nix/store/mpi0xx3npi99i72n80q43bmx7ypn85rp-libinput-1.31.3-dev/include -I/nix/store/gxwk0j6mpbm0xav65bhdi3adfy1n9pr9-libxkbcommon-1.13.2-dev/include -I/nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/include -I/nix/store/agci6w9kz0mp83agd4lk7czp1nc04x24-libxcb-errors-1.0.1-dev/include -I/nix/store/pin3xqcdb62vj58y0ffklaqcvmfbv3an-libxcb-wm-0.4.2-dev/include --no-gnu-unique   -c src/cursor.cpp -o out/cursor.o
src/cursor.cpp:5:10: fatal error: hyprland/src/managers/CursorManager.hpp: No such file or directory
    5 | #include &lt;hyprland/src/managers/CursorManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:26: out/cursor.o] Error 1</pre>

hyprlandPlugins.hyprgrass
<pre>../src/TouchVisualizer.cpp: In constructor &#x27;Visualizer::Visualizer()&#x27;:
../src/TouchVisualizer.cpp:17:38: error: &#x27;PI&#x27; was not declared in this scope
   17 |     cairo_arc(cairo, R, R, R, 0, 2 * PI);
      |                                      ^~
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
[10/15] Compiling C++ object src/libhyprgrass.so.p/ShimTrackpadGestures.cpp.o
[11/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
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
<pre>    libexecdir   : /nix/store/spy5lyzp63v5vqicrd4q9s848k6s8b4q-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/spy5lyzp63v5vqicrd4q9s848k6s8b4q-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/spy5lyzp63v5vqicrd4q9s848k6s8b4q-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/spy5lyzp63v5vqicrd4q9s848k6s8b4q-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/spy5lyzp63v5vqicrd4q9s848k6s8b4q-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/fhp3n8416jk8ijxpf53x1wkinh18rm3v-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/m7d0nxdgh85ym1mp948lg242qni0vasb-hyprland-0.56.0-dev/include -I/nix/store/m7d0nxdgh85ym1mp948lg242qni0vasb-hyprland-0.56.0-dev/include/hyprland/protocols -I/nix/store/m7d0nxdgh85ym1mp948lg242qni0vasb-hyprland-0.56.0-dev/include/hyprland -I/nix/store/m7d0nxdgh85ym1mp948lg242qni0vasb-hyprland-0.56.0-dev/include/hyprland/src -I/nix/store/sky4fii2rx1klckr1mcpghk97r4d3b6s-aquamarine-0.14.0-dev/include -I/nix/store/3h6xnv0614bd6q4x57sjlrxy0hhshkkg-cairo-1.18.4-dev/include/cairo -I/nix/store/qmajm5vxiwziaw4d34d5mwiy39d65wj4-freetype-2.14.3-dev/include/freetype2 -I/nix/store/qmajm5vxiwziaw4d34d5mwiy39d65wj4-freetype-2.14.3-dev/include -I/nix/store/7w2z7kbvifnwg57divcmygmysqwa59s2-libxcb-1.17.0-dev/include -I/nix/store/i9ri3yzm7dkm9pmmp9qm8d3bnrv3fv3n-hyprcursor-0.1.13-dev/include -I/nix/store/8b6dqm43x2hnjvsffqxfswj0a6cirwws-hyprgraphics-0.5.1-dev/include -I/nix/store/y2gj3qdrqrxgcp9csw059nybkdglzfp6-hyprlang-0.6.8-dev/include -I/nix/store/k9disp2f6j4jf043s7rzlm74hb34qhx5-hyprutils-0.14.0-dev/include -I/nix/store/gmjap7779bi62jq6gfnbc6qmhg3kzvps-libglvnd-1.7.0-dev/include -I/nix/store/7syv288j5rzlm6rzrl29h2skdakb82zf-libdrm-2.4.134-dev/include -I/nix/store/7syv288j5rzlm6rzrl29h2skdakb82zf-libdrm-2.4.134-dev/include/libdrm -I/nix/store/mpi0xx3npi99i72n80q43bmx7ypn85rp-libinput-1.31.3-dev/include -I/nix/store/gxwk0j6mpbm0xav65bhdi3adfy1n9pr9-libxkbcommon-1.13.2-dev/include -I/nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/include -I/nix/store/agci6w9kz0mp83agd4lk7czp1nc04x24-libxcb-errors-1.0.1-dev/include -I/nix/store/pin3xqcdb62vj58y0ffklaqcvmfbv3an-libxcb-wm-0.4.2-dev/include -I/nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
../src/main.cpp:20:10: fatal error: hyprland/src/helpers/Monitor.hpp: No such file or directory
   20 | #include &lt;hyprland/src/helpers/Monitor.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>      |                                            ^~~~~~~~~
/build/source/ImgBorder.cpp:204:44: error: narrowing conversion of &#x27;10497&#x27; from &#x27;int&#x27; to &#x27;uint8_t&#x27; {aka &#x27;unsigned char&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.1.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  204 |                                   .wrapX = GL_REPEAT,
      |                                            ^~~~~~~~~
/build/source/ImgBorder.cpp:215:44: error: narrowing conversion of &#x27;10497&#x27; from &#x27;int&#x27; to &#x27;uint8_t&#x27; {aka &#x27;unsigned char&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.1.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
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
