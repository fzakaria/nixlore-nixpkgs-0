From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc16: 16.1.0 -> 16.2.0
Date: Fri, 07 Aug 2026 16:34:55 +0000
Message-ID: <550182.c5219617560@nixpkgs.nixlore.dev>
In-Reply-To: <550182@nixpkgs.nixlore.dev>
References: <550182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550182#issuecomment-5219617560
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550182`
Commit: `7583ee2e137de54199851946821250ba0b9d76c1`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- gnat16Packages.gpr2
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 65 packages built:

- aquamarine
- fastStdenv
- gcc16 (gcc_latest)
- gcc16Stdenv
- gccgo16
- gfortran16
- gnat16 (gnat16Packages.gnat)
- gnat16Packages.gnatcoll-core
- gnat16Packages.gnatcoll-cpp
- gnat16Packages.gnatcoll-db2ada
- gnat16Packages.gnatcoll-gmp
- gnat16Packages.gnatcoll-iconv
- gnat16Packages.gnatcoll-lzma
- gnat16Packages.gnatcoll-omp
- gnat16Packages.gnatcoll-postgres
- gnat16Packages.gnatcoll-python3
- gnat16Packages.gnatcoll-readline
- gnat16Packages.gnatcoll-sql
- gnat16Packages.gnatcoll-sqlite
- gnat16Packages.gnatcoll-syslog
- gnat16Packages.gnatcoll-xref
- gnat16Packages.gnatcoll-zlib
- gnat16Packages.gnatinspect
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.xmlada
- grimblast
- hdrop
- hyprcursor
- hyprgraphics
- hypridle
- hyprland
- hyprland-protocols
- hyprland-qt-support
- hyprland-qtutils
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlang
- hyprlauncher
- hyprlock
- hyprmoncfg
- hyprpaper
- hyprpicker
- hyprpolkitagent
- hyprpwcenter
- hyprshade
- hyprshell
- hyprshot
- hyprshutdown
- hyprsunset
- hyprsysteminfo
- hyprtoolkit
- hyprutils
- hyprwayland-scanner
- hyprwire
- nwg-panel
- tests.cc-wrapper.gccTests.gcc16Stdenv
- tests.cc-wrapper.supported
- tests.config-nix-unit
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

gnat16Packages.gpr2
<pre>gpr2-project-attribute-set.ads:167:09: error: component &quot;Ref&quot; of type &quot;Reference_Type&quot; has limited type
gpr2-log.ads:137:09: error: completion of nonlimited type cannot be limited
gpr2-log.ads:137:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-log.ads:145:09: error: completion of nonlimited type cannot be limited
gpr2-log.ads:145:09: error: component &quot;Ref&quot; of type &quot;Reference_Type&quot; has limited type
gpr2-project-import-set.ads:95:09: error: completion of nonlimited type cannot be limited
gpr2-project-import-set.ads:95:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-project-attribute-set.ads:158:09: error: completion of nonlimited type cannot be limited
gpr2-project-attribute-set.ads:158:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-project-attribute-set.ads:167:09: error: completion of nonlimited type cannot be limited
gpr2-project-attribute-set.ads:167:09: error: component &quot;Ref&quot; of type &quot;Reference_Type&quot; has limited type

   compilation of gpr2-kb-embedded.adb failed
   compilation of gpr2-project_parser-set.ads failed
   compilation of gpr2-project_parser.adb failed
   compilation of gpr2-build-view_tables.adb failed
   compilation of gpr2-view_internal.adb failed

gprbuild: *** compilation phase failed
make: *** [Makefile:177: build-lib-static] Error 4</pre>

hyprlandPlugins.hyprgrass
<pre>../src/gestures/Actions.cpp:80:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   80 |     switch (event.type) {
      |            ^
[6/15] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
FAILED: [code=1] src/gestures/libgestures.a.p/Gestures.cpp.o
g++ -Isrc/gestures/libgestures.a.p -Isrc/gestures -I../src/gestures -I/nix/store/lq5l1ng2z58c6phfk6saarb4bnkgcbwk-wf-touch-0-unstable-2026-07-18-dev/include -I/nix/store/vkm1v1fynfzr265bjf1r2llx0c3kh353-glm-1.0.3/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -Wimplicit-fallthrough -Wall -fPIC -MD -MQ src/gestures/libgestures.a.p/Gestures.cpp.o -MF src/gestures/libgestures.a.p/Gestures.cpp.o.d -o src/gestures/libgestures.a.p/Gestures.cpp.o -c ../src/gestures/Gestures.cpp
In file included from ../src/gestures/Gestures.cpp:2:
../src/gestures/Actions.hpp:143:10: error: &#x27;bool PinchAction::exceeds_tolerance(const wf::touch::gesture_state_t&amp;)&#x27; marked &#x27;override&#x27;, but does not override
  143 |     bool exceeds_tolerance(const wf::touch::gesture_state_t&amp; state) override;
      |          ^~~~~~~~~~~~~~~~~
[7/15] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[8/15] Compiling C++ object src/libhyprgrass.so.p/VecSet.cpp.o
[9/15] Compiling C++ object src/libhyprgrass.so.p/ShimTrackpadGestures.cpp.o
[10/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
../src/gestures/test/test.cpp: In function &#x27;void ProcessEvent(CMockGestureManager&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/test/test.cpp:93:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   93 |     switch (ev.type) {
      |            ^
[11/15] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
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
<pre>    libexecdir   : /nix/store/qadpsbd51f1fm3cfyp1pldrmg92sd4xn-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/qadpsbd51f1fm3cfyp1pldrmg92sd4xn-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/qadpsbd51f1fm3cfyp1pldrmg92sd4xn-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/qadpsbd51f1fm3cfyp1pldrmg92sd4xn-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/qadpsbd51f1fm3cfyp1pldrmg92sd4xn-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/vqnp9w33c613xl7ism88wx69rqaabamn-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j8
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/2x6sv2whqrfyswp5ji446j7zhjs1b081-hyprland-0.56.1-dev/include -I/nix/store/2x6sv2whqrfyswp5ji446j7zhjs1b081-hyprland-0.56.1-dev/include/hyprland/protocols -I/nix/store/2x6sv2whqrfyswp5ji446j7zhjs1b081-hyprland-0.56.1-dev/include/hyprland -I/nix/store/2x6sv2whqrfyswp5ji446j7zhjs1b081-hyprland-0.56.1-dev/include/hyprland/src -I/nix/store/8177k1cd0w8s3qz4sbr1k62yzwwn75s8-aquamarine-0.14.0-dev/include -I/nix/store/vs10a1my389qmw4a9ps1qz9fv8pmhgl7-cairo-1.18.4-dev/include/cairo -I/nix/store/dyf771n6s2n4916xc3wg7lgqszlip9si-freetype-2.14.3-dev/include/freetype2 -I/nix/store/dyf771n6s2n4916xc3wg7lgqszlip9si-freetype-2.14.3-dev/include -I/nix/store/l70jpsv521n0zx0199hf6vqbq6qjgppn-libxcb-1.17.0-dev/include -I/nix/store/adp20pp8aijxac8v9m1l8rs1ys1vmc5p-hyprcursor-0.1.13-dev/include -I/nix/store/zssgb9g9wmjmxpgqvsflfcs7bskdrzqp-hyprgraphics-0.5.1-dev/include -I/nix/store/iyvaxkb4hyw7s13drrasw56vy2zq0n8q-hyprlang-0.6.8-dev/include -I/nix/store/nx5dis1am8dp45xfy1wbbb1bwi8cgjph-hyprutils-0.14.0-dev/include -I/nix/store/y5445kw5xwvmkhvz98s9vh3yxvss600i-libglvnd-1.7.0-dev/include -I/nix/store/gnrrrqbjmns7r53k5wriafbfnx3hsp9l-libdrm-2.4.134-dev/include -I/nix/store/gnrrrqbjmns7r53k5wriafbfnx3hsp9l-libdrm-2.4.134-dev/include/libdrm -I/nix/store/25z81mr9anpamdwv7lizq5l56hhq6kmi-libinput-1.31.3-dev/include -I/nix/store/xb0m5rc3gi06vkqgy7imdj10s1185cf6-libxkbcommon-1.13.2-dev/include -I/nix/store/jyjdglbd9bv9n7b7r8vr99m9034jdz3m-wayland-1.26.0-dev/include -I/nix/store/vcl6ia5qz55ydav3ffih745mp4kqmc9a-libxcb-errors-1.0.1-dev/include -I/nix/store/cbw5jckk8dxsxv0kh551cn5kymyazg6m-libxcb-wm-0.4.2-dev/include -I/nix/store/scw2w86511nai0fvx7hhcj9lr8rbrigf-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
../src/main.cpp:20:10: fatal error: hyprland/src/helpers/Monitor.hpp: No such file or directory
   20 | #include &lt;hyprland/src/helpers/Monitor.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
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
