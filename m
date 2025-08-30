From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.i3ipc: fix build, refactor
Date: Sat, 30 Aug 2025 22:16:24 +0000
Message-ID: <438729.c3239577481@nixpkgs.nixlore.dev>
In-Reply-To: <438729@nixpkgs.nixlore.dev>
References: <438729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438729#issuecomment-3239577481
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, another flaky test? Can't reproduce the `python312Packages.i3ipc` build failure locally.

Update: Yup, second run passed. Disabling `test/test_window.py::TestWindow::test_detailed_window_event`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438729`
Commit: [`d4c673ded9116624f044cb04853d1aed8ab957cf`](https://github.com/NixOS/nixpkgs/commit/d4c673ded9116624f044cb04853d1aed8ab957cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4c673ded9116624f044cb04853d1aed8ab957cf..pull/438729/head))
Merge: [`3c05c724733d02a6499fc1d4f1f6f6a820f38038`](https://github.com/NixOS/nixpkgs/commit/3c05c724733d02a6499fc1d4f1f6f6a820f38038)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/17349052535

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.i3ipc
- python312Packages.i3ipc.dist
- python312Packages.powerline
- python312Packages.powerline.dist
- python312Packages.py3status
- python312Packages.py3status.dist

  :white_check_mark: 33 packages built:

- autotiling
- autotiling.dist
- flashfocus
- flashfocus.dist
- i3-balance-workspace
- i3-balance-workspace.dist
- i3-resurrect
- i3-resurrect.dist
- i3-swallow
- i3-swallow.dist
- i3-wk-switch
- i3a
- i3a.dist
- i3altlayout
- i3altlayout.dist
- kitti3
- kitti3.dist
- nwg-displays
- nwg-displays.dist
- nwg-panel
- nwg-panel.dist
- nwg-wrapper
- nwg-wrapper.dist
- powerline (python313Packages.powerline)
- powerline.dist (python313Packages.powerline.dist)
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python313Packages.py3status
- python313Packages.py3status.dist
- raiseorlaunch
- raiseorlaunch.dist
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency

---
### `aarch64-linux`

  :white_check_mark: 39 packages built:

- autotiling
- autotiling.dist
- flashfocus
- flashfocus.dist
- i3-balance-workspace
- i3-balance-workspace.dist
- i3-resurrect
- i3-resurrect.dist
- i3-swallow
- i3-swallow.dist
- i3-wk-switch
- i3a
- i3a.dist
- i3altlayout
- i3altlayout.dist
- kitti3
- kitti3.dist
- nwg-displays
- nwg-displays.dist
- nwg-panel
- nwg-panel.dist
- nwg-wrapper
- nwg-wrapper.dist
- powerline (python313Packages.powerline)
- powerline.dist (python313Packages.powerline.dist)
- python312Packages.i3ipc
- python312Packages.i3ipc.dist
- python312Packages.powerline
- python312Packages.powerline.dist
- python312Packages.py3status
- python312Packages.py3status.dist
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python313Packages.py3status
- python313Packages.py3status.dist
- raiseorlaunch
- raiseorlaunch.dist
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
