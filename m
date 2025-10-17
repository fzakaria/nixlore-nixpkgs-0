From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprutils: 0.9.0 -> 0.10.0, add logger as maintainer
Date: Fri, 17 Oct 2025 01:15:53 +0000
Message-ID: <448674.c3413429950@nixpkgs.nixlore.dev>
In-Reply-To: <448674@nixpkgs.nixlore.dev>
References: <448674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448674#issuecomment-3413429950
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448674`
Commit: `8062a9ec0229033aa9a3a1a2cb4ef45ed62ede03`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- hyprlandPlugins.hyprgrass

  :white_check_mark: 46 packages built:

- aquamarine
- aquamarine.dev
- grimblast
- hdrop
- hyprcursor
- hyprcursor.dev
- hyprcursor.lib
- hyprgraphics
- hyprgraphics.dev
- hypridle
- hyprland
- hyprland-qt-support
- hyprland-qtutils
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
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprlang
- hyprlang.dev
- hyprlock
- hyprmagnifier
- hyprpanel
- hyprpaper
- hyprpicker
- hyprpolkitagent
- hyprshade
- hyprshade.dist
- hyprshot
- hyprsunset
- hyprsysteminfo
- hyprutils
- hyprutils.dev
- nwg-panel
- nwg-panel.dist
- xdg-desktop-portal-hyprland

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hyprlandPlugins.hyprgrass

  :white_check_mark: 46 packages built:

- aquamarine
- aquamarine.dev
- grimblast
- hdrop
- hyprcursor
- hyprcursor.dev
- hyprcursor.lib
- hyprgraphics
- hyprgraphics.dev
- hypridle
- hyprland
- hyprland-qt-support
- hyprland-qtutils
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
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprlang
- hyprlang.dev
- hyprlock
- hyprmagnifier
- hyprpanel
- hyprpaper
- hyprpicker
- hyprpolkitagent
- hyprshade
- hyprshade.dist
- hyprshot
- hyprsunset
- hyprsysteminfo
- hyprutils
- hyprutils.dev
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

---

Error logs: `aarch64-linux`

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
