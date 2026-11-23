From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlplusplus: 3.4.0 -> 3.5.1
Date: Mon, 23 Nov 2026 07:22:55 +0000
Message-ID: <591380.c7094268732@nixpkgs.nixlore.dev>
In-Reply-To: <591380@nixpkgs.nixlore.dev>
References: <591380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591380#issuecomment-7094268732
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591380`
Commit: `f4ca6f6ca54e5b770f96b9c96a8c3e65fa447dac`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- nixl
- python313Packages.nixl
- python314Packages.nixl

  ❌ 6 packages failed to build:

- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders
- hyprlandPlugins.hypr-dynamic-cursors
- noctalia
- hyprlandPlugins.hyprgrass

  ✅ 65 packages built:

- buildbox
- hyprcursor
- buildstream
- bibata-caelestia
- circt
- fusesoc
- glasgow
- hyprlandPlugins.borders-plus-plus
- hyprland
- mesonlsp
- mcy
- hyprlandPlugins.hyprfocus
- hdrop
- hyprlandPlugins.hy3
- hyprlandPlugins.csgo-vulkan-fix
- hyprshot
- caelestia-shell
- openroad
- hyprshell
- in-formant
- hyprlandPlugins.hyprbars
- librelane
- cynthion
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- hyprlandPlugins.hypr-darkwindow
- python313Packages.yosys
- python314Packages.edalize
- python314Packages.luna-soc
- yosys (python314Packages.yosys)
- sby
- python314Packages.luna-usb
- hyprshade
- python313Packages.edalize
- prismlauncher-unwrapped
- slang-server
- tomlplusplus
- sv-lang
- hyprlandPlugins.hyprspace
- umbriel
- silice
- grimblast
- goldendict-ng
- spaghettikart
- slang-format
- nwg-panel
- prismlauncher
- yosys-ghdl
- hyprmoncfg
- vimPlugins.slang-server-nvim
- vacask
- xemu
- pineconemc-unwrapped
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- xdg-desktop-portal-umbriel
- noctalia-greeter
- python313Packages.luna-usb
- python313Packages.luna-soc
- pineconemc
- python314Packages.cynthion
- python313Packages.cynthion
- yosys-bluespec

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprsplit
<pre>  User defined options
    auto_features: enabled
    bindir       : /nix/store/zzi3gyq1h0fnw7y7slrn1shdqddb2wx0-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/zzi3gyq1h0fnw7y7slrn1shdqddb2wx0-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/zzi3gyq1h0fnw7y7slrn1shdqddb2wx0-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/zzi3gyq1h0fnw7y7slrn1shdqddb2wx0-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/zzi3gyq1h0fnw7y7slrn1shdqddb2wx0-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/zzi3gyq1h0fnw7y7slrn1shdqddb2wx0-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/zzi3gyq1h0fnw7y7slrn1shdqddb2wx0-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/zzi3gyq1h0fnw7y7slrn1shdqddb2wx0-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/zzi3gyq1h0fnw7y7slrn1shdqddb2wx0-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/qkf85h13rwxf7yyjgqnlz4fipphwv0jy-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6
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
/nix/store/k56wkz3k3hsm3agaqrxk6qcmhx9ch3j8-hyprland-0.57.2-dev/include/hyprland/src/workspace/HLWorkspace.hpp:87:38: note: declared private here
   87 |         bool                         m_visible    = false;
      |                                      ^~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/hcla6wn1gwk0czi6sdsdzj1xbrw9bsbi-hyprutils-0.14.4-dev/include/hyprutils/memory/UniquePtr.hpp:166:34: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  166 |         return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/ImgBorderPassElement.hpp:12:7: note: because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   12 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorderPassElement.hpp:4:
  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/k56wkz3k3hsm3agaqrxk6qcmhx9ch3j8-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/k56wkz3k3hsm3agaqrxk6qcmhx9ch3j8-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:93: CMakeFiles/imgborders.dir/ImgBorderPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/hcla6wn1gwk0czi6sdsdzj1xbrw9bsbi-hyprutils-0.14.4-dev/include/hyprutils/memory/UniquePtr.hpp:166:34: error: invalid new-expression of abstract class type &#x27;CCursorPassElement&#x27;
  166 |         return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from src/cursor.cpp:31:
src/render/CursorPassElement.hpp:7:7: note: because the following virtual functions are pure within &#x27;CCursorPassElement&#x27;:
    7 | class CCursorPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~
In file included from /nix/store/k56wkz3k3hsm3agaqrxk6qcmhx9ch3j8-hyprland-0.57.2-dev/include/hyprland/src/render/pass/Pass.hpp:4,
                 from /nix/store/k56wkz3k3hsm3agaqrxk6qcmhx9ch3j8-hyprland-0.57.2-dev/include/hyprland/src/render/OpenGL.hpp:27,
                 from src/cursor.cpp:7:
  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/k56wkz3k3hsm3agaqrxk6qcmhx9ch3j8-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/k56wkz3k3hsm3agaqrxk6qcmhx9ch3j8-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
make: *** [Makefile:26: out/cursor.o] Error 1</pre>

noctalia
<pre>[189/189] 🌓 noctalia:brightness_service                                   11s
[189/189] 🌔 noctalia:brightness_service                                   12s
[189/189] 🌕 noctalia:brightness_service                                   13s
[189/189] 🌖 noctalia:brightness_service                                   14s
[189/189] 🌗 noctalia:brightness_service                                   15s
[189/189] 🌘 noctalia:brightness_service                                   16s
[189/189] 🌑 noctalia:brightness_service                                   17s
[189/189] 🌒 noctalia:brightness_service                                   18s
[189/189] 🌓 noctalia:brightness_service                                   19s
[189/189] 🌔 noctalia:brightness_service                                   20s
189/189 noctalia:brightness_service                         OK             21.50s

Summary of Failures:

 53/189 noctalia:config_schema_roundtrip           FAIL            0.05s   exit status 1

Ok:                188
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

hyprlandPlugins.hyprgrass
<pre>      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[7/15] Compiling C++ object src/gestures/libgestures.a.p/Actions.cpp.o
FAILED: [code=1] src/gestures/libgestures.a.p/Actions.cpp.o
g++ -Isrc/gestures/libgestures.a.p -Isrc/gestures -I../src/gestures -I/nix/store/hrkncgrbmi81hmzii39462j2lvfachkj-wf-touch-0-unstable-2026-07-18-dev/include -I/nix/store/38nppy83k1bwikzwqk36082dcwdh66kr-glm-1.0.3/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -Wimplicit-fallthrough -Wall -fPIC -MD -MQ src/gestures/libgestures.a.p/Actions.cpp.o -MF src/gestures/libgestures.a.p/Actions.cpp.o.d -o src/gestures/libgestures.a.p/Actions.cpp.o -c ../src/gestures/Actions.cpp
In file included from ../src/gestures/Actions.cpp:1:
../src/gestures/Actions.hpp:143:10: error: &#x27;bool PinchAction::exceeds_tolerance(const wf::touch::gesture_state_t&amp;)&#x27; marked &#x27;override&#x27;, but does not override
  143 |     bool exceeds_tolerance(const wf::touch::gesture_state_t&amp; state) override;
      |          ^~~~~~~~~~~~~~~~~
../src/gestures/Actions.cpp: In member function &#x27;virtual wf::touch::action_status_t LongPress::update_state(const wf::touch::gesture_state_t&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/Actions.cpp:80:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   80 |     switch (event.type) {
      |            ^
[8/15] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[9/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
../src/gestures/test/test.cpp: In function &#x27;void ProcessEvent(CMockGestureManager&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/test/test.cpp:93:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   93 |     switch (ev.type) {
      |            ^
ninja: build stopped: subcommand failed.</pre>
