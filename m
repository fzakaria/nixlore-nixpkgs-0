From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.51.0 -> 0.51.1
Date: Wed, 24 Sep 2025 17:47:48 +0000
Message-ID: <445845.c3330026618@nixpkgs.nixlore.dev>
In-Reply-To: <445845@nixpkgs.nixlore.dev>
References: <445845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445845#issuecomment-3330026618
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445845`
Commit: `38249382085a00f4ee71d6368e3ac64522f204cc`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit

  :white_check_mark: 23 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshot
- nwg-panel
- nwg-panel.dist
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprgrass
<pre>../src/GestureManager.cpp:364:34: error: &#x27;class CInputManager&#x27; has no member named &#x27;endWorkspaceSwipe&#x27;
  364 |                 g_pInputManager-&gt;endWorkspaceSwipe();
      |                                  ^~~~~~~~~~~~~~~~~
../src/GestureManager.cpp: In member function &#x27;bool GestureManager::handleWorkspaceSwipe(GestureDirection)&#x27;:
../src/GestureManager.cpp:383:26: error: &#x27;class CInputManager&#x27; has no member named &#x27;beginWorkspaceSwipe&#x27;
  383 |         g_pInputManager-&gt;beginWorkspaceSwipe();
      |                          ^~~~~~~~~~~~~~~~~~~
../src/GestureManager.cpp: In member function &#x27;void GestureManager::updateWorkspaceSwipe()&#x27;:
../src/GestureManager.cpp:392:26: error: &#x27;class CInputManager&#x27; has no member named &#x27;m_activeSwipe&#x27;
  392 |         g_pInputManager-&gt;m_activeSwipe.pWorkspaceBegin-&gt;m_renderOffset-&gt;getConfig()-&gt;pValues-&gt;internalStyle ==
      |                          ^~~~~~~~~~~~~
../src/GestureManager.cpp:394:26: error: &#x27;class CInputManager&#x27; has no member named &#x27;m_activeSwipe&#x27;
  394 |         g_pInputManager-&gt;m_activeSwipe.pWorkspaceBegin-&gt;m_renderOffset-&gt;getConfig()
      |                          ^~~~~~~~~~~~~
../src/GestureManager.cpp:407:22: error: &#x27;class CInputManager&#x27; has no member named &#x27;updateWorkspaceSwipe&#x27;
  407 |     g_pInputManager-&gt;updateWorkspaceSwipe(VERTANIMS ? -swipe_delta.y : -swipe_delta.x);
      |                      ^~~~~~~~~~~~~~~~~~~~
[11/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
[12/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprspace
<pre>src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Overview.cpp:2:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Render.cpp:2:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.cpp:5:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:7: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>../src/main.cpp:460:23: note: there are 3 candidates
/nix/store/l72n9f4jjkvhhps102gvj008si8iwnjf-hyprland-0.51.1-dev/include/hyprland/src/desktop/Workspace.hpp:106:13: note: candidate 1: &#x27;bool valid(const PHLWORKSPACE&amp;)&#x27;
  106 | inline bool valid(const PHLWORKSPACE&amp; ref) {
      |             ^~~~~
/nix/store/l72n9f4jjkvhhps102gvj008si8iwnjf-hyprland-0.51.1-dev/include/hyprland/src/desktop/Workspace.hpp:106:39: note: no known conversion for argument 1 from &#x27;const Hyprutils::Memory::CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;const PHLWORKSPACE&amp;&#x27; {aka &#x27;const Hyprutils::Memory::CSharedPointer&lt;CWorkspace&gt;&amp;&#x27;}
  106 | inline bool valid(const PHLWORKSPACE&amp; ref) {
      |                   ~~~~~~~~~~~~~~~~~~~~^~~
/nix/store/l72n9f4jjkvhhps102gvj008si8iwnjf-hyprland-0.51.1-dev/include/hyprland/src/desktop/Window.hpp:455:13: note: candidate 2: &#x27;bool valid(PHLWINDOW)&#x27;
  455 | inline bool valid(PHLWINDOW w) {
      |             ^~~~~
/nix/store/l72n9f4jjkvhhps102gvj008si8iwnjf-hyprland-0.51.1-dev/include/hyprland/src/desktop/Window.hpp:455:29: note: no known conversion for argument 1 from &#x27;const Hyprutils::Memory::CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;PHLWINDOW&#x27; {aka &#x27;Hyprutils::Memory::CSharedPointer&lt;CWindow&gt;&#x27;}
  455 | inline bool valid(PHLWINDOW w) {
      |                   ~~~~~~~~~~^
/nix/store/l72n9f4jjkvhhps102gvj008si8iwnjf-hyprland-0.51.1-dev/include/hyprland/src/desktop/Window.hpp:459:13: note: candidate 3: &#x27;bool valid(PHLWINDOWREF)&#x27;
  459 | inline bool valid(PHLWINDOWREF w) {
      |             ^~~~~
/nix/store/l72n9f4jjkvhhps102gvj008si8iwnjf-hyprland-0.51.1-dev/include/hyprland/src/desktop/Window.hpp:459:32: note: no known conversion for argument 1 from &#x27;CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;CWeakPointer&lt;CWindow&gt;&#x27;
  459 | inline bool valid(PHLWINDOWREF w) {
      |                   ~~~~~~~~~~~~~^
ninja: build stopped: subcommand failed.</pre>
