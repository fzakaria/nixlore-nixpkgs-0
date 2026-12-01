From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlplusplus: 3.4.0 -> 3.5.1
Date: Tue, 01 Dec 2026 21:56:58 +0000
Message-ID: <591380.c7327051771@nixpkgs.nixlore.dev>
In-Reply-To: <591380@nixpkgs.nixlore.dev>
References: <591380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591380#issuecomment-7327051771
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591380`
Commit: `0cb937470e9c8ac67ae58c38c26fb5ba5463f57a`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- nixl
- python313Packages.nixl
- python314Packages.nixl

  ❌ 6 packages failed to build:

- hyprlandPlugins.hyprtasking
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- librelane

  ✅ 65 packages built:

- bibata-caelestia
- buildstream
- buildbox
- circt
- hyprcursor
- hyprland
- hyprlandPlugins.borders-plus-plus
- in-formant
- hyprlandPlugins.hy3
- mesonlsp
- hyprlandPlugins.hyprbars
- hdrop
- noctalia-greeter
- hyprshot
- grimblast
- mcy
- hyprmoncfg
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hypr-darkwindow
- goldendict-ng
- hyprlandPlugins.hyprfocus
- hyprshade
- python313Packages.amaranth-boards
- python313Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth
- python314Packages.amaranth-soc
- python314Packages.edalize
- fusesoc
- python314Packages.luna-soc
- yosys (python314Packages.yosys)
- sby
- hyprshell
- slang-format
- slang-server
- python314Packages.luna-usb
- sv-lang
- tomlplusplus
- python313Packages.yosys
- silice
- spaghettikart
- python313Packages.edalize
- noctalia
- openroad
- nwg-panel
- python313Packages.luna-usb
- yosys-ghdl
- xemu
- python313Packages.amaranth-soc
- python313Packages.luna-soc
- vacask
- vimPlugins.slang-server-nvim
- umbriel
- hyprlandPlugins.hyprspace
- xdg-desktop-portal-umbriel
- caelestia-shell
- prismlauncher-unwrapped
- glasgow
- pineconemc-unwrapped
- cynthion
- python314Packages.cynthion
- python313Packages.cynthion
- pineconemc
- prismlauncher
- yosys-bluespec

---

Error logs: `x86_64-linux`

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
/nix/store/a3wr204cbd9rhcsq1m2mm8z2dk5mc8bb-hyprland-0.57.2-dev/include/hyprland/src/workspace/HLWorkspace.hpp:90:38: note: declared private here
   90 |         WorkspaceID                  m_id;
      |                                      ^~~~
../src/layout/grid.cpp:586:22: error: &#x27;bool Workspace::CHLWorkspace::m_visible&#x27; is private within this context
  586 |     start_workspace-&gt;m_visible = true;
      |                      ^~~~~~~~~
/nix/store/a3wr204cbd9rhcsq1m2mm8z2dk5mc8bb-hyprland-0.57.2-dev/include/hyprland/src/workspace/HLWorkspace.hpp:87:38: note: declared private here
   87 |         bool                         m_visible    = false;
      |                                      ^~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprsplit
<pre>  User defined options
    auto_features: enabled
    bindir       : /nix/store/n9hlh4a5pxfsmv9xjxqjmza4347rzwg9-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/n9hlh4a5pxfsmv9xjxqjmza4347rzwg9-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/n9hlh4a5pxfsmv9xjxqjmza4347rzwg9-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/n9hlh4a5pxfsmv9xjxqjmza4347rzwg9-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/n9hlh4a5pxfsmv9xjxqjmza4347rzwg9-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/n9hlh4a5pxfsmv9xjxqjmza4347rzwg9-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/n9hlh4a5pxfsmv9xjxqjmza4347rzwg9-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/n9hlh4a5pxfsmv9xjxqjmza4347rzwg9-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/n9hlh4a5pxfsmv9xjxqjmza4347rzwg9-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/pz2pnmd4n382mxx7xgiwf7lj3a3s00md-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6
ninja: error: &#x27;build/meson-private/sanity_check_for_cpp.cpp&#x27;, needed by &#x27;libhyprsplit.so.p/meson-generated_.._build_meson-private_sanity_check_for_cpp.cpp.o&#x27;, missing and no known rule to make it</pre>

hyprlandPlugins.imgborders
<pre>      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/4v29c3pbjc9lqckq71asnsykdr8mkv91-hyprutils-0.14.4-dev/include/hyprutils/memory/UniquePtr.hpp:166:34: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  166 |         return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/ImgBorderPassElement.hpp:12:7: note: because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   12 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorderPassElement.hpp:4:
  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/a3wr204cbd9rhcsq1m2mm8z2dk5mc8bb-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/a3wr204cbd9rhcsq1m2mm8z2dk5mc8bb-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:96: CMakeFiles/imgborders.dir/ImgBorderPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:82: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:139: all] Error 2</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/4v29c3pbjc9lqckq71asnsykdr8mkv91-hyprutils-0.14.4-dev/include/hyprutils/memory/UniquePtr.hpp:166:34: error: invalid new-expression of abstract class type &#x27;CCursorPassElement&#x27;
  166 |         return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from src/cursor.cpp:31:
src/render/CursorPassElement.hpp:7:7: note: because the following virtual functions are pure within &#x27;CCursorPassElement&#x27;:
    7 | class CCursorPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~
In file included from /nix/store/a3wr204cbd9rhcsq1m2mm8z2dk5mc8bb-hyprland-0.57.2-dev/include/hyprland/src/render/pass/Pass.hpp:4,
                 from /nix/store/a3wr204cbd9rhcsq1m2mm8z2dk5mc8bb-hyprland-0.57.2-dev/include/hyprland/src/render/OpenGL.hpp:27,
                 from src/cursor.cpp:7:
  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/a3wr204cbd9rhcsq1m2mm8z2dk5mc8bb-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/a3wr204cbd9rhcsq1m2mm8z2dk5mc8bb-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
make: *** [Makefile:26: out/cursor.o] Error 1</pre>

hyprlandPlugins.hyprgrass
<pre>  143 |     bool exceeds_tolerance(const wf::touch::gesture_state_t&amp; state) override;
      |          ^~~~~~~~~~~~~~~~~
../src/gestures/Actions.cpp: In member function &#x27;virtual wf::touch::action_status_t LongPress::update_state(const wf::touch::gesture_state_t&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/Actions.cpp:80:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   80 |     switch (event.type) {
      |            ^
[7/15] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
FAILED: [code=1] src/gestures/libgestures.a.p/Gestures.cpp.o
g++ -Isrc/gestures/libgestures.a.p -Isrc/gestures -I../src/gestures -I/nix/store/jyvxd5rqxavxc5gqjbafb0l2jy4jpx45-wf-touch-0-unstable-2026-07-18-dev/include -I/nix/store/zrxpaycalifzd9m4shv75jr4vv9wnfx8-glm-1.0.3/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -Wimplicit-fallthrough -Wall -fPIC -MD -MQ src/gestures/libgestures.a.p/Gestures.cpp.o -MF src/gestures/libgestures.a.p/Gestures.cpp.o.d -o src/gestures/libgestures.a.p/Gestures.cpp.o -c ../src/gestures/Gestures.cpp
In file included from ../src/gestures/Gestures.cpp:2:
../src/gestures/Actions.hpp:143:10: error: &#x27;bool PinchAction::exceeds_tolerance(const wf::touch::gesture_state_t&amp;)&#x27; marked &#x27;override&#x27;, but does not override
  143 |     bool exceeds_tolerance(const wf::touch::gesture_state_t&amp; state) override;
      |          ^~~~~~~~~~~~~~~~~
[8/15] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[9/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
../src/gestures/test/test.cpp: In function &#x27;void ProcessEvent(CMockGestureManager&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/test/test.cpp:93:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   93 |     switch (ev.type) {
      |            ^
ninja: build stopped: subcommand failed.</pre>
