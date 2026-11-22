From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.i3ipc: raise test timeout on darwin
Date: Sun, 22 Nov 2026 02:36:52 +0000
Message-ID: <591159.c7073014788@nixpkgs.nixlore.dev>
In-Reply-To: <591159@nixpkgs.nixlore.dev>
References: <591159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591159#issuecomment-7073014788
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR only affects Darwin. I therefore checked whether i3ipc and its dependent packages still build without problems on Linux. The result is positive throughout.

nixpkgs-review result:

* Tested on `x86_64-linux` with `nixpkgs-review pr 591159` against the current `master`.
* All 21 packages built successfully.
* Including `i3ipc`, `py3status`, `powerline`, `nwg-panel`, `nwg-displays`, `autotiling`, `flashfocus`, `kitti3` and `raiseorlaunch`.
* No build failures.

As expected, the change to the Darwin-specific test timeout has no negative impact on Linux.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591159`
Commit: `303e41ddf57232322915c958c419e925ffa8c0c0`

---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- autotiling
- flashfocus
- i3-balance-workspace
- i3-resurrect
- i3-swallow
- i3-wk-switch
- i3a
- i3altlayout
- kitti3
- nwg-displays
- nwg-panel
- nwg-wrapper
- powerline (python314Packages.powerline)
- python313Packages.i3ipc
- python313Packages.powerline
- python313Packages.py3status
- python314Packages.i3ipc
- python314Packages.py3status
- raiseorlaunch
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency

---

Note: This comment was created with the help of a translation tool.
