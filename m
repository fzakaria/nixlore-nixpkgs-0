From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hyprland: 0.56.2 -> 0.57.0
Date: Thu, 29 Oct 2026 10:20:47 +0000
Message-ID: <580006.c6494063655@nixpkgs.nixlore.dev>
In-Reply-To: <580006@nixpkgs.nixlore.dev>
References: <580006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580006#issuecomment-6494063655
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580006`
Commit: `fbca339649bd4d01b69018a71d45ba52fe5ed7ac`

---
### `x86_64-linux`

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- hyprland-qtutils

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 8 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors

  ✅ 15 packages built:

- caelestia-shell
- hyprmoncfg
- hyprshade
- hyprshell
- hyprshot
- nwg-panel
- hyprland-guiutils
- hdrop
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.borders-plus-plus
- hyprland
- hyprlandPlugins.hyprbars
- grimblast
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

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

hyprlandPlugins.hyprsplit
<pre>  User defined options
    auto_features: enabled
    bindir       : /nix/store/xp0jlksv7qdrk5m4qfr4f7maiwrzv3gn-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/xp0jlksv7qdrk5m4qfr4f7maiwrzv3gn-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/xp0jlksv7qdrk5m4qfr4f7maiwrzv3gn-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/xp0jlksv7qdrk5m4qfr4f7maiwrzv3gn-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/xp0jlksv7qdrk5m4qfr4f7maiwrzv3gn-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/xp0jlksv7qdrk5m4qfr4f7maiwrzv3gn-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/xp0jlksv7qdrk5m4qfr4f7maiwrzv3gn-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/xp0jlksv7qdrk5m4qfr4f7maiwrzv3gn-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/xp0jlksv7qdrk5m4qfr4f7maiwrzv3gn-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/nyjr5b3ib747yls4n9jq5ijr6wqg6wdc-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32
ninja: error: &#x27;build/meson-private/sanity_check_for_cpp.cpp&#x27;, needed by &#x27;libhyprsplit.so.p/meson-generated_.._build_meson-private_sanity_check_for_cpp.cpp.o&#x27;, missing and no known rule to make it</pre>

hyprlandPlugins.hyprtasking
<pre>      |                                           build_overview_layout
../src/layout/linear.cpp:398:73: error: &#x27;class State::Workspace::CQuery&#x27; has no member named &#x27;id&#x27;
  398 |         const PHLWORKSPACE workspace = State::workspaceState()-&gt;query().id(ws_id).run();
      |                                                                         ^~
../src/layout/linear.cpp:400:91: error: could not convert &#x27;{&lt;expression error&gt;, &lt;expression error&gt;}&#x27; from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;Hyprutils::Math::CBox&#x27;
  400 |         CBox global_box = {ws_layout.box.pos() + monitor-&gt;m_position, ws_layout.box.size()};
      |                                                                                           ^
      |                                                                                           |
      |                                                                                           &lt;brace-enclosed initializer list&gt;
../src/layout/linear.cpp:411:26: error: &#x27;class Render::IHyprRenderer&#x27; has no member named &#x27;m_renderPass&#x27;; did you mean &#x27;startRenderPass&#x27;?
  411 |         g_pHyprRenderer-&gt;m_renderPass.add(makeUnique&lt;CBorderPassElement&gt;(data));
      |                          ^~~~~~~~~~~~
      |                          startRenderPass
../src/layout/linear.cpp:423:22: error: &#x27;bool Workspace::CHLWorkspace::m_visible&#x27; is private within this context
  423 |     start_workspace-&gt;m_visible = true;
      |                      ^~~~~~~~~
/nix/store/k9fa4awj3qs7xngq0910134r326da83b-hyprland-0.57.0-dev/include/hyprland/src/workspace/HLWorkspace.hpp:87:38: note: declared private here
   87 |         bool                         m_visible    = false;
      |                                      ^~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/5jzr5852n7wyvki081pvf4yy6sdb41ra-hyprutils-0.14.3-dev/include/hyprutils/memory/UniquePtr.hpp:166:34: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  166 |         return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/ImgBorderPassElement.hpp:12:7: note: because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   12 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorderPassElement.hpp:4:
  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/k9fa4awj3qs7xngq0910134r326da83b-hyprland-0.57.0-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/k9fa4awj3qs7xngq0910134r326da83b-hyprland-0.57.0-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:93: CMakeFiles/imgborders.dir/ImgBorderPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-darkwindow
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/35719ma6icbxjq1vrigsnjs9y5rhprdx-source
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
build flags: SHELL=/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash
g++ -I/nix/store/k9fa4awj3qs7xngq0910134r326da83b-hyprland-0.57.0-dev/include -I/nix/store/k9fa4awj3qs7xngq0910134r326da83b-hyprland-0.57.0-dev/include/hyprland/protocols -I/nix/store/k9fa4awj3qs7xngq0910134r326da83b-hyprland-0.57.0-dev/include/hyprland -I/nix/store/k9fa4awj3qs7xngq0910134r326da83b-hyprland-0.57.0-dev/include/hyprland/src -I/nix/store/vp935zai42y39alr88dahpphl13f9lxg-aquamarine-0.15.1-dev/include -I/nix/store/6yifl48z2vd1s5n3p872ilckkwbaq96i-cairo-1.18.4-dev/include/cairo -I/nix/store/jpnd5wfvvva2hp63wl348ldxgl4lk25a-freetype-2.14.3-dev/include/freetype2 -I/nix/store/jpnd5wfvvva2hp63wl348ldxgl4lk25a-freetype-2.14.3-dev/include -I/nix/store/hdkn50x441a5r9l2i3p0wmjk8kb98bs8-pixman-0.46.4/include/pixman-1 -I/nix/store/axiicpnijqgmj403jpqga6k0j1sqypjj-libxcb-1.17.0-dev/include -I/nix/store/04fsaanlydg6fbdmfa0aw5vgp7r6ww5w-hyprcursor-0.1.13-dev/include -I/nix/store/4136q4r9pdqakn0b8qdk0gxwqnzp75kc-hyprgraphics-0.5.1-dev/include -I/nix/store/2pfllsj761dzm8cwjhgblm8rmgrr8q3z-hyprlang-0.6.8-dev/include -I/nix/store/5jzr5852n7wyvki081pvf4yy6sdb41ra-hyprutils-0.14.3-dev/include -I/nix/store/7gm24cv1yy7d225qjswxwmr6b02ik884-libglvnd-1.7.0-dev/include -I/nix/store/bvfayc21wafivfm336sis18p2f5dq1s1-libdrm-2.4.134-dev/include -I/nix/store/bvfayc21wafivfm336sis18p2f5dq1s1-libdrm-2.4.134-dev/include/libdrm -I/nix/store/1m4v8vwk0rrbnsyxjbxhjsx311plglin-libinput-1.31.3-dev/include -I/nix/store/5pq7mhgzqn8qgv41ff6dj3c2rhkqgalx-libxkbcommon-1.13.2-dev/include -I/nix/store/yxzfyllyg8ghjpywdv8z9489d32mjq4x-wayland-1.26.0-dev/include -I/nix/store/q0pi5v2n3il8j9wr540cqr0m49mz40am-libxcb-errors-1.0.1-dev/include -I/nix/store/icnm8zna7l9dbbrcv6z3jajfpw7irj94-libxcb-wm-0.4.2-dev/include -fPIC --no-gnu-unique -Isrc/ -g -std=c++2b -MT out/obj/CustomShader.o -MMD -MP -MF out/obj/CustomShader.d -c src/CustomShader.cpp -o out/obj/CustomShader.o
In file included from src/CustomShader.cpp:7:
src/State.h:17:10: fatal error: hyprland/src/config/legacy/ConfigManager.hpp: No such file or directory
   17 | #include &lt;hyprland/src/config/legacy/ConfigManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:24: out/obj/CustomShader.o] Error 1</pre>

hyprlandPlugins.hy3
<pre>    • candidate 3: &#x27;Hyprutils::Math::CBox::CBox()&#x27;
      /nix/store/5jzr5852n7wyvki081pvf4yy6sdb41ra-hyprutils-0.14.3-dev/include/hyprutils/math/Box.hpp:70:9:
         70 |         CBox() {
            |         ^~~~
      • candidate expects 0 arguments, 2 provided
    • candidate 4: &#x27;Hyprutils::Math::CBox::CBox(double, double, double, double)&#x27;
      /nix/store/5jzr5852n7wyvki081pvf4yy6sdb41ra-hyprutils-0.14.3-dev/include/hyprutils/math/Box.hpp:61:9:
         61 |         CBox(double x_, double y_, double w_, double h_) {
            |         ^~~~
      • candidate expects 4 arguments, 2 provided
    • candidate 5: &#x27;constexpr Hyprutils::Math::CBox::CBox(const Hyprutils::Math::CBox&amp;)&#x27;
      /nix/store/5jzr5852n7wyvki081pvf4yy6sdb41ra-hyprutils-0.14.3-dev/include/hyprutils/math/Box.hpp:52:11:
         52 |     class CBox {
            |           ^~~~
      • candidate expects 1 argument, 2 provided
    • candidate 6: &#x27;constexpr Hyprutils::Math::CBox::CBox(Hyprutils::Math::CBox&amp;&amp;)&#x27;
      • candidate expects 1 argument, 2 provided
make[2]: *** [CMakeFiles/hy3.dir/build.make:163: CMakeFiles/hy3.dir/src/render.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/5jzr5852n7wyvki081pvf4yy6sdb41ra-hyprutils-0.14.3-dev/include/hyprutils/memory/UniquePtr.hpp:166:34: error: invalid new-expression of abstract class type &#x27;CCursorPassElement&#x27;
  166 |         return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from src/cursor.cpp:31:
src/render/CursorPassElement.hpp:7:7: note: because the following virtual functions are pure within &#x27;CCursorPassElement&#x27;:
    7 | class CCursorPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~
In file included from /nix/store/k9fa4awj3qs7xngq0910134r326da83b-hyprland-0.57.0-dev/include/hyprland/src/render/pass/Pass.hpp:4,
                 from /nix/store/k9fa4awj3qs7xngq0910134r326da83b-hyprland-0.57.0-dev/include/hyprland/src/render/OpenGL.hpp:27,
                 from src/cursor.cpp:7:
  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/k9fa4awj3qs7xngq0910134r326da83b-hyprland-0.57.0-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/k9fa4awj3qs7xngq0910134r326da83b-hyprland-0.57.0-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
make: *** [Makefile:26: out/cursor.o] Error 1</pre>
