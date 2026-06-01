From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: 4.24 -> 4.25.1
Date: Mon, 01 Jun 2026 12:07:07 +0000
Message-ID: <526392.c4592418491@nixpkgs.nixlore.dev>
In-Reply-To: <526392@nixpkgs.nixlore.dev>
References: <526392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526392#issuecomment-4592418491
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526392`
Commit: `f42c7fa7e6050f0a1abfc14218ec41fd67dd6714`

---
### `x86_64-linux`

  :x: 25 packages failed to build:

- autotiling
- flashfocus
- i3
- i3-balance-workspace
- i3-layout-manager
- i3-resurrect
- i3-swallow
- i3-wk-switch
- i3a
- i3altlayout
- kitti3
- nwg-displays
- nwg-panel
- nwg-wrapper
- polybarFull
- powerline (python313Packages.powerline)
- python313Packages.i3ipc
- python313Packages.py3status
- python314Packages.i3ipc
- python314Packages.powerline
- python314Packages.py3status
- raiseorlaunch
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- xkb-switch-i3

  :white_check_mark: 1 package built:

- i3-rounded

---

i3
<pre>[:100] /build/source/testcases/t/127-regress-floating-parent.t: finished
[:100] /build/source/testcases/t/128-open-order.t: starting
[:100] /build/source/testcases/t/128-open-order.t: finished
[:100] /build/source/testcases/t/129-focus-after-close.t: starting
[:100] /build/source/testcases/t/129-focus-after-close.t: finished
[:100] /build/source/testcases/t/130-close-empty-split.t: starting
[:100] /build/source/testcases/t/130-close-empty-split.t: finished
[:100] /build/source/testcases/t/131-stacking-order.t: starting
[:100] /build/source/testcases/t/131-stacking-order.t: finished
[:100] /build/source/testcases/t/132-move-workspace.t: starting
[:100] /build/source/testcases/t/132-move-workspace.t: finished
[:100] /build/source/testcases/t/133-size-hints.t: starting
[:100] /build/source/testcases/t/133-size-hints.t: finished
[:100] /build/source/testcases/t/134-invalid-command.t: starting
[:100] /build/source/testcases/t/134-invalid-command.t: finished
[:100] /build/source/testcases/t/135-floating-focus.t: starting
[:100] /build/source/testcases/t/135-floating-focus.t: finished
[:100] /build/source/testcases/t/136-floating-ws-empty.t: starting
[:100] /build/source/testcases/t/136-floating-ws-empty.t: BAILOUT
===== End of test log =====</pre>
