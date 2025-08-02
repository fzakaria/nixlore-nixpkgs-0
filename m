From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] linuxKernel.packages.linux*.v4l2loopback: 0.15.0 -> 0.15.1
Date: Sat, 02 Aug 2025 10:34:33 +0000
Message-ID: <430084.c3146423816@nixpkgs.nixlore.dev>
In-Reply-To: <430084@nixpkgs.nixlore.dev>
References: <430084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430084#issuecomment-3146423816
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430084`
Commit: `434cddede7c844f57693ab3d80077baa98865884`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- linuxKernel.packages.linux_5_10.v4l2loopback
- linuxKernel.packages.linux_5_10.v4l2loopback.bin
- linuxPackages_latest-libre.v4l2loopback (linuxKernel.packages.linux_latest_libre.v4l2loopback)
- linuxPackages_latest-libre.v4l2loopback.bin (linuxKernel.packages.linux_latest_libre.v4l2loopback.bin)
- linuxPackages-libre.v4l2loopback (linuxKernel.packages.linux_libre.v4l2loopback)
- linuxPackages-libre.v4l2loopback.bin (linuxKernel.packages.linux_libre.v4l2loopback.bin)

  :white_check_mark: 32 packages built:

- linuxPackages_5_10_hardened.v4l2loopback (linuxKernel.packages.linux_5_10_hardened.v4l2loopback)
- linuxPackages_5_10_hardened.v4l2loopback.bin (linuxKernel.packages.linux_5_10_hardened.v4l2loopback.bin)
- linuxKernel.packages.linux_5_15.v4l2loopback
- linuxKernel.packages.linux_5_15.v4l2loopback.bin
- linuxPackages_5_15_hardened.v4l2loopback (linuxKernel.packages.linux_5_15_hardened.v4l2loopback)
- linuxPackages_5_15_hardened.v4l2loopback.bin (linuxKernel.packages.linux_5_15_hardened.v4l2loopback.bin)
- linuxKernel.packages.linux_5_4.v4l2loopback
- linuxKernel.packages.linux_5_4.v4l2loopback.bin
- linuxKernel.packages.linux_6_1.v4l2loopback
- linuxKernel.packages.linux_6_1.v4l2loopback.bin
- linuxPackages.v4l2loopback (linuxKernel.packages.linux_6_12.v4l2loopback)
- linuxPackages.v4l2loopback.bin (linuxKernel.packages.linux_6_12.v4l2loopback.bin)
- linuxPackages_hardened.v4l2loopback (linuxPackages_6_12_hardened.v4l2loopback)
- linuxPackages_hardened.v4l2loopback.bin (linuxPackages_6_12_hardened.v4l2loopback.bin)
- linuxKernel.packages.linux_6_15.v4l2loopback
- linuxKernel.packages.linux_6_15.v4l2loopback.bin
- linuxPackages_latest.v4l2loopback (linuxKernel.packages.linux_6_16.v4l2loopback)
- linuxPackages_latest.v4l2loopback.bin (linuxKernel.packages.linux_6_16.v4l2loopback.bin)
- linuxPackages_6_1_hardened.v4l2loopback (linuxKernel.packages.linux_6_1_hardened.v4l2loopback)
- linuxPackages_6_1_hardened.v4l2loopback.bin (linuxKernel.packages.linux_6_1_hardened.v4l2loopback.bin)
- linuxKernel.packages.linux_6_6.v4l2loopback
- linuxKernel.packages.linux_6_6.v4l2loopback.bin
- linuxPackages_6_6_hardened.v4l2loopback (linuxKernel.packages.linux_6_6_hardened.v4l2loopback)
- linuxPackages_6_6_hardened.v4l2loopback.bin (linuxKernel.packages.linux_6_6_hardened.v4l2loopback.bin)
- linuxPackages_lqx.v4l2loopback (linuxKernel.packages.linux_lqx.v4l2loopback)
- linuxPackages_lqx.v4l2loopback.bin (linuxKernel.packages.linux_lqx.v4l2loopback.bin)
- linuxPackages_xanmod.v4l2loopback (linuxKernel.packages.linux_xanmod.v4l2loopback)
- linuxPackages_xanmod.v4l2loopback.bin (linuxKernel.packages.linux_xanmod.v4l2loopback.bin)
- linuxPackages_xanmod_latest.v4l2loopback (linuxKernel.packages.linux_xanmod_latest.v4l2loopback, linuxPackages_xanmod_stable.v4l2loopback)
- linuxPackages_xanmod_latest.v4l2loopback.bin (linuxKernel.packages.linux_xanmod_latest.v4l2loopback.bin, linuxPackages_xanmod_stable.v4l2loopback.bin)
- linuxPackages_zen.v4l2loopback (linuxKernel.packages.linux_zen.v4l2loopback)
- linuxPackages_zen.v4l2loopback.bin (linuxKernel.packages.linux_zen.v4l2loopback.bin)

5_10 is failing to build #428118
