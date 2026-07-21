From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alttab: 1.7.1 -> 1.8.0; xdotool: enable on darwin
Date: Tue, 21 Jul 2026 01:46:44 +0000
Message-ID: <511271.c5029295561@nixpkgs.nixlore.dev>
In-Reply-To: <511271@nixpkgs.nixlore.dev>
References: <511271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511271#issuecomment-5029295561
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511271 --tests`
Commit: `ab12919e8cd6ac6c6f97767191bd5f9b925c8190`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- alttab

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- alttab

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.dragonfly
- python314Packages.dragonfly

  :white_check_mark: 7 packages built:

- alttab
- clipmenu
- fff
- jumpapp
- keepass
- snipt
- xdotool

---

python313Packages.dragonfly
<pre>copying build/lib/dragonfly/examples/_functions_example.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/examples
copying build/lib/dragonfly/examples/_fruit_toggle.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/examples
copying build/lib/dragonfly/examples/dfly-loader-wsr.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/examples
copying build/lib/dragonfly/examples/_notepad_foodgroups.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/examples
copying build/lib/dragonfly/examples/sphinx_wave_transcriber.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/examples
copying build/lib/dragonfly/examples/wsr_module_loader_plus.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/examples
copying build/lib/dragonfly/examples/_window_movement_example.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/examples
copying build/lib/dragonfly/examples/_notepad_example.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/examples
creating build/bdist.macosx-14.0-arm64/wheel/dragonfly/actions
copying build/lib/dragonfly/actions/_test_x11_text_key.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/actions
copying build/lib/dragonfly/actions/action_context.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/actions
copying build/lib/dragonfly/actions/action_key.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/actions
copying build/lib/dragonfly/actions/typeables.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/actions
copying build/lib/dragonfly/actions/action_focuswindow.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/actions
copying build/lib/dragonfly/actions/action_startapp.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/actions
copying build/lib/dragonfly/actions/action_cmd.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/actions
copying build/lib/dragonfly/actions/actions.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/actions
copying build/lib/dragonfly/actions/__init__.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/actions
copying build/lib/dragonfly/actions/sendinput.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./dragonfly/actions
copying build/lib/dragonfly/actions/action_base_keyboard.py -&gt; build/bdist.macosx-14.0</pre>

python314Packages.dragonfly
<pre>copying dragonfly/windows/darwin_window.py -&gt; build/lib/dragonfly/windows
copying dragonfly/windows/darwin_monitor.py -&gt; build/lib/dragonfly/windows
copying dragonfly/windows/point.py -&gt; build/lib/dragonfly/windows
copying dragonfly/windows/x11_monitor.py -&gt; build/lib/dragonfly/windows
copying dragonfly/windows/win32_clipboard.py -&gt; build/lib/dragonfly/windows
copying dragonfly/windows/rectangle.py -&gt; build/lib/dragonfly/windows
copying dragonfly/windows/base_monitor.py -&gt; build/lib/dragonfly/windows
copying dragonfly/windows/clipboard.py -&gt; build/lib/dragonfly/windows
copying dragonfly/windows/pyperclip_clipboard.py -&gt; build/lib/dragonfly/windows
copying dragonfly/windows/x11_window.py -&gt; build/lib/dragonfly/windows
creating build/lib/dragonfly/rpc
copying dragonfly/rpc/server.py -&gt; build/lib/dragonfly/rpc
copying dragonfly/rpc/methods.py -&gt; build/lib/dragonfly/rpc
copying dragonfly/rpc/util.py -&gt; build/lib/dragonfly/rpc
copying dragonfly/rpc/security.py -&gt; build/lib/dragonfly/rpc
copying dragonfly/rpc/__init__.py -&gt; build/lib/dragonfly/rpc
creating build/lib/dragonfly/accessibility
copying dragonfly/accessibility/controller.py -&gt; build/lib/dragonfly/accessibility
copying dragonfly/accessibility/__init__.py -&gt; build/lib/dragonfly/accessibility
copying dragonfly/accessibility/atspi.py -&gt; build/lib/dragonfly/accessi</pre>
