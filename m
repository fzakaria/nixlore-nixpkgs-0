From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] openrazer: 3.10.1 -> 3.10.3
Date: Mon, 04 Aug 2025 02:58:28 +0000
Message-ID: <426784.c3148983052@nixpkgs.nixlore.dev>
In-Reply-To: <426784@nixpkgs.nixlore.dev>
References: <426784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426784#issuecomment-3148983052
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426784`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16711515403

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_13.openrazer
- linuxKernel.packages.linux_6_13_hardened.openrazer
- linuxKernel.packages.linux_6_14.openrazer
- linuxKernel.packages.linux_6_14_hardened.openrazer
- linuxKernel.packages.linux_ham.openrazer
- linuxPackages_6_13_hardened.openrazer
- linuxPackages_6_14_hardened.openrazer
- linuxPackages_ham.openrazer

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_5_10.openrazer
- linuxPackages_latest-libre.openrazer (linuxKernel.packages.linux_latest_libre.openrazer)
- linuxPackages-libre.openrazer (linuxKernel.packages.linux_libre.openrazer)

  :white_check_mark: 29 packages built:

- linuxPackages_5_10_hardened.openrazer (linuxKernel.packages.linux_5_10_hardened.openrazer)
- linuxKernel.packages.linux_5_15.openrazer
- linuxPackages_5_15_hardened.openrazer (linuxKernel.packages.linux_5_15_hardened.openrazer)
- linuxKernel.packages.linux_5_4.openrazer
- linuxKernel.packages.linux_6_1.openrazer
- linuxPackages.openrazer (linuxKernel.packages.linux_6_12.openrazer)
- linuxPackages_hardened.openrazer (linuxPackages_6_12_hardened.openrazer)
- linuxKernel.packages.linux_6_15.openrazer
- linuxPackages_6_1_hardened.openrazer (linuxKernel.packages.linux_6_1_hardened.openrazer)
- linuxKernel.packages.linux_6_6.openrazer
- linuxPackages_6_6_hardened.openrazer (linuxKernel.packages.linux_6_6_hardened.openrazer)
- linuxPackages_lqx.openrazer (linuxKernel.packages.linux_lqx.openrazer)
- linuxPackages_xanmod.openrazer (linuxKernel.packages.linux_xanmod.openrazer)
- linuxPackages_xanmod_latest.openrazer (linuxKernel.packages.linux_xanmod_latest.openrazer, linuxPackages_xanmod_stable.openrazer)
- linuxPackages_zen.openrazer (linuxKernel.packages.linux_zen.openrazer)
- linuxPackages_latest.openrazer
- openrazer-daemon (python312Packages.openrazer-daemon)
- openrazer-daemon.dist (python312Packages.openrazer-daemon.dist)
- openrazer-daemon.man (python312Packages.openrazer-daemon.man)
- polychromatic
- python312Packages.openrazer
- python312Packages.openrazer.dist
- python313Packages.openrazer
- python313Packages.openrazer-daemon
- python313Packages.openrazer-daemon.dist
- python313Packages.openrazer-daemon.man
- python313Packages.openrazer.dist
- razer-cli
- razer-cli.dist

---
### `aarch64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_13.openrazer
- linuxKernel.packages.linux_6_13_hardened.openrazer
- linuxKernel.packages.linux_6_14.openrazer
- linuxKernel.packages.linux_6_14_hardened.openrazer
- linuxKernel.packages.linux_ham.openrazer
- linuxPackages_6_13_hardened.openrazer
- linuxPackages_6_14_hardened.openrazer
- linuxPackages_ham.openrazer

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_5_4.openrazer
- linuxPackages_latest-libre.openrazer (linuxKernel.packages.linux_latest_libre.openrazer)
- linuxPackages-libre.openrazer (linuxKernel.packages.linux_libre.openrazer)

  :white_check_mark: 25 packages built:

- linuxKernel.packages.linux_5_10.openrazer
- linuxPackages_5_10_hardened.openrazer (linuxKernel.packages.linux_5_10_hardened.openrazer)
- linuxKernel.packages.linux_5_15.openrazer
- linuxPackages_5_15_hardened.openrazer (linuxKernel.packages.linux_5_15_hardened.openrazer)
- linuxKernel.packages.linux_6_1.openrazer
- linuxPackages.openrazer (linuxKernel.packages.linux_6_12.openrazer)
- linuxPackages_hardened.openrazer (linuxPackages_6_12_hardened.openrazer)
- linuxKernel.packages.linux_6_15.openrazer
- linuxPackages_6_1_hardened.openrazer (linuxKernel.packages.linux_6_1_hardened.openrazer)
- linuxKernel.packages.linux_6_6.openrazer
- linuxPackages_6_6_hardened.openrazer (linuxKernel.packages.linux_6_6_hardened.openrazer)
- linuxPackages_latest.openrazer
- openrazer-daemon (python312Packages.openrazer-daemon)
- openrazer-daemon.dist (python312Packages.openrazer-daemon.dist)
- openrazer-daemon.man (python312Packages.openrazer-daemon.man)
- polychromatic
- python312Packages.openrazer
- python312Packages.openrazer.dist
- python313Packages.openrazer
- python313Packages.openrazer-daemon
- python313Packages.openrazer-daemon.dist
- python313Packages.openrazer-daemon.man
- python313Packages.openrazer.dist
- razer-cli
- razer-cli.dist
