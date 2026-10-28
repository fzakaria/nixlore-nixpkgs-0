From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hyprland: 0.56.2 -> 0.57.0
Date: Wed, 28 Oct 2026 11:50:18 +0000
Message-ID: <580006.c6468220358@nixpkgs.nixlore.dev>
In-Reply-To: <580006@nixpkgs.nixlore.dev>
References: <580006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580006#issuecomment-6468220358
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580006`
Commit: `cd373dc5f00a35705a45d4c29e8eeb3f058f7a2d`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 12 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.hy3
- hyprlandPlugins.csgo-vulkan-fix

  ✅ 13 packages built:

- caelestia-shell
- hyprmoncfg
- hyprshade
- hyprshell
- hyprshot
- hyprsunset
- nwg-panel
- hypridle
- hyprland-protocols
- xdg-desktop-portal-hyprland
- hyprland
- hdrop
- grimblast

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
    bindir       : /nix/store/wr2rnmsnqlyzjn4n818vhvks180bazqv-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/wr2rnmsnqlyzjn4n818vhvks180bazqv-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/wr2rnmsnqlyzjn4n818vhvks180bazqv-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/wr2rnmsnqlyzjn4n818vhvks180bazqv-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/wr2rnmsnqlyzjn4n818vhvks180bazqv-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/wr2rnmsnqlyzjn4n818vhvks180bazqv-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/wr2rnmsnqlyzjn4n818vhvks180bazqv-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/wr2rnmsnqlyzjn4n818vhvks180bazqv-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/wr2rnmsnqlyzjn4n818vhvks180bazqv-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/nyjr5b3ib747yls4n9jq5ijr6wqg6wdc-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32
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
/nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland/src/workspace/HLWorkspace.hpp:90:38: note: declared private here
   90 |         WorkspaceID                  m_id;
      |                                      ^~~~
../src/layout/grid.cpp:586:22: error: &#x27;bool Workspace::CHLWorkspace::m_visible&#x27; is private within this context
  586 |     start_workspace-&gt;m_visible = true;
      |                      ^~~~~~~~~
/nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland/src/workspace/HLWorkspace.hpp:87:38: note: declared private here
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
    /nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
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
g++ -I/nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include -I/nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland/protocols -I/nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland -I/nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland/src -I/nix/store/vp935zai42y39alr88dahpphl13f9lxg-aquamarine-0.15.1-dev/include -I/nix/store/6yifl48z2vd1s5n3p872ilckkwbaq96i-cairo-1.18.4-dev/include/cairo -I/nix/store/jpnd5wfvvva2hp63wl348ldxgl4lk25a-freetype-2.14.3-dev/include/freetype2 -I/nix/store/jpnd5wfvvva2hp63wl348ldxgl4lk25a-freetype-2.14.3-dev/include -I/nix/store/hdkn50x441a5r9l2i3p0wmjk8kb98bs8-pixman-0.46.4/include/pixman-1 -I/nix/store/axiicpnijqgmj403jpqga6k0j1sqypjj-libxcb-1.17.0-dev/include -I/nix/store/04fsaanlydg6fbdmfa0aw5vgp7r6ww5w-hyprcursor-0.1.13-dev/include -I/nix/store/4136q4r9pdqakn0b8qdk0gxwqnzp75kc-hyprgraphics-0.5.1-dev/include -I/nix/store/2pfllsj761dzm8cwjhgblm8rmgrr8q3z-hyprlang-0.6.8-dev/include -I/nix/store/5jzr5852n7wyvki081pvf4yy6sdb41ra-hyprutils-0.14.3-dev/include -I/nix/store/7gm24cv1yy7d225qjswxwmr6b02ik884-libglvnd-1.7.0-dev/include -I/nix/store/bvfayc21wafivfm336sis18p2f5dq1s1-libdrm-2.4.134-dev/include -I/nix/store/bvfayc21wafivfm336sis18p2f5dq1s1-libdrm-2.4.134-dev/include/libdrm -I/nix/store/1m4v8vwk0rrbnsyxjbxhjsx311plglin-libinput-1.31.3-dev/include -I/nix/store/5pq7mhgzqn8qgv41ff6dj3c2rhkqgalx-libxkbcommon-1.13.2-dev/include -I/nix/store/yxzfyllyg8ghjpywdv8z9489d32mjq4x-wayland-1.26.0-dev/include -I/nix/store/q0pi5v2n3il8j9wr540cqr0m49mz40am-libxcb-errors-1.0.1-dev/include -I/nix/store/icnm8zna7l9dbbrcv6z3jajfpw7irj94-libxcb-wm-0.4.2-dev/include -fPIC --no-gnu-unique -Isrc/ -g -std=c++2b -MT out/obj/CustomShader.o -MMD -MP -MF out/obj/CustomShader.d -c src/CustomShader.cpp -o out/obj/CustomShader.o
In file included from src/CustomShader.cpp:7:
src/State.h:17:10: fatal error: hyprland/src/config/legacy/ConfigManager.hpp: No such file or directory
   17 | #include &lt;hyprland/src/config/legacy/ConfigManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:24: out/obj/CustomShader.o] Error 1</pre>

hyprlandPlugins.hyprfocus
<pre>      |                    ^~~~~~~~~~~~
      |                    isFloating
/build/hyprfocus/main.cpp: In function &#x27;void pluginExit()&#x27;:
/build/hyprfocus/main.cpp:193:17: error: no matching function for call to &#x27;Desktop::View::CWindow::alpha(Desktop::View::eWindowAlpha)&#x27;
  193 |         w-&gt;alpha(Desktop::View::WINDOW_ALPHA_ACTIVE)-&gt;setCallbackOnEnd(nullptr);
      |         ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  • there are 2 candidates
    • candidate 1: &#x27;virtual Desktop::Types::CMultiAVarContainer&lt;float, unsigned char&gt;&amp; Desktop::View::CWindow::alpha()&#x27;
      /nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland/src/desktop/view/window/Window.hpp:157:67:
        157 |         virtual Types::CMultiAVarContainer&lt;float, uint8_t&gt;&amp;       alpha() override;
            |                                                                   ^~~~~
      • candidate expects 0 arguments, 1 provided
    • candidate 2: &#x27;virtual Desktop::Types::CMultiAVarContainer&lt;float, unsigned char&gt;&amp; Desktop::View::CWindow::alpha() const&#x27;
      /nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland/src/desktop/view/window/Window.hpp:158:67:
        158 |         virtual const Types::CMultiAVarContainer&lt;float, uint8_t&gt;&amp; alpha() const override;
            |                                                                   ^~~~~
      • candidate expects 0 arguments, 1 provided
make[2]: *** [CMakeFiles/hyprfocus.dir/build.make:93: CMakeFiles/hyprfocus.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprfocus.dir/all] Error 2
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
In file included from /nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland/src/render/pass/Pass.hpp:4,
                 from /nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland/src/render/OpenGL.hpp:27,
                 from src/cursor.cpp:7:
  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/n8j6ickh0iby9abkzbmk6pnnag3mviyz-hyprland-0.57.0-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
make: *** [Makefile:26: out/cursor.o] Error 1</pre>

hyprlandPlugins.hyprbars
<pre>/build/hyprbars/BarPassElement.hpp:17:43: error: &#x27;virtual bool CBarPassElement::needsLiveBlur()&#x27; marked &#x27;override&#x27;, but does not override
   17 |     virtual bool                          needsLiveBlur() override;
      |                                           ^~~~~~~~~~~~~
/build/hyprbars/BarPassElement.hpp:18:43: error: &#x27;virtual bool CBarPassElement::needsPrecomputeBlur()&#x27; marked &#x27;override&#x27;, but does not override
   18 |     virtual bool                          needsPrecomputeBlur() override;
      |                                           ^~~~~~~~~~~~~~~~~~~
/build/hyprbars/BarPassElement.hpp:19:43: error: &#x27;virtual std::optional&lt;Hyprutils::Math::CBox&gt; CBarPassElement::boundingBox()&#x27; marked &#x27;override&#x27;, but does not override
   19 |     virtual std::optional&lt;CBox&gt;           boundingBox() override;
      |                                           ^~~~~~~~~~~
/build/hyprbars/BarPassElement.cpp: In member function &#x27;virtual std::vector&lt;Hyprutils::Memory::CUniquePointer&lt;IPassElement&gt; &gt; CBarPassElement::draw()&#x27;:
/build/hyprbars/BarPassElement.cpp:13:44: error: &#x27;class Render::IHyprRenderer&#x27; has no member named &#x27;m_renderData&#x27;
   13 |     data.deco-&gt;renderPass(g_pHyprRenderer-&gt;m_renderData.pMonitor.lock(), data.a);
      |                                            ^~~~~~~~~~~~
/build/hyprbars/BarPassElement.cpp: In member function &#x27;virtual std::optional&lt;Hyprutils::Math::CBox&gt; CBarPassElement::boundingBox()&#x27;:
/build/hyprbars/BarPassElement.cpp:29:71: error: &#x27;class Render::IHyprRenderer&#x27; has no member named &#x27;m_renderData&#x27;
   29 |     return data.deco-&gt;assignedBoxGlobal().translate(-g_pHyprRenderer-&gt;m_renderData.pMonitor-&gt;m_position).expand(10);
      |                                                                       ^~~~~~~~~~~~
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:79: CMakeFiles/hyprbars.dir/BarPassElement.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprbars.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.borders-plus-plus
<pre>make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:93: CMakeFiles/borders-plus-plus.dir/borderDeco.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:121: CMakeFiles/borders-plus-plus.dir/main.cpp.o] Error 1
In file included from /build/borders-plus-plus/BorderppPassElement.cpp:1:
/build/borders-plus-plus/BorderppPassElement.hpp:16:43: error: &#x27;virtual std::vector&lt;Hyprutils::Memory::CUniquePointer&lt;IPassElement&gt; &gt; CBorderPPPassElement::draw()&#x27; marked &#x27;override&#x27;, but does not override
   16 |     virtual std::vector&lt;UP&lt;IPassElement&gt;&gt; draw() override;
      |                                           ^~~~
/build/borders-plus-plus/BorderppPassElement.hpp:17:43: error: &#x27;virtual bool CBorderPPPassElement::needsLiveBlur()&#x27; marked &#x27;override&#x27;, but does not override
   17 |     virtual bool                          needsLiveBlur() override;
      |                                           ^~~~~~~~~~~~~
/build/borders-plus-plus/BorderppPassElement.hpp:18:43: error: &#x27;virtual bool CBorderPPPassElement::needsPrecomputeBlur()&#x27; marked &#x27;override&#x27;, but does not override
   18 |     virtual bool                          needsPrecomputeBlur() override;
      |                                           ^~~~~~~~~~~~~~~~~~~
/build/borders-plus-plus/BorderppPassElement.cpp: In member function &#x27;virtual std::vector&lt;Hyprutils::Memory::CUniquePointer&lt;IPassElement&gt; &gt; CBorderPPPassElement::draw()&#x27;:
/build/borders-plus-plus/BorderppPassElement.cpp:11:42: error: &#x27;class Render::IHyprRenderer&#x27; has no member named &#x27;m_renderData&#x27;
   11 |     data.deco-&gt;drawPass(g_pHyprRenderer-&gt;m_renderData.pMonitor.lock(), data.a);
      |                                          ^~~~~~~~~~~~
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:79: CMakeFiles/borders-plus-plus.dir/BorderppPassElement.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/borders-plus-plus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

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

hyprlandPlugins.csgo-vulkan-fix
<pre>    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/csgo-vulkan-fix/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32 SHELL=/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash
[ 33%] Building CXX object CMakeFiles/csgo-vulkan-fix.dir/main.cpp.o
[ 66%] Building CXX object CMakeFiles/csgo-vulkan-fix.dir/CMakeFiles/4.4.4/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
/build/csgo-vulkan-fix/main.cpp:8:10: fatal error: hyprland/src/desktop/view/Window.hpp: No such file or directory
    8 | #include &lt;hyprland/src/desktop/view/Window.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/csgo-vulkan-fix.dir/build.make:93: CMakeFiles/csgo-vulkan-fix.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/csgo-vulkan-fix.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
