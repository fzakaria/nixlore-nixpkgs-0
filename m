From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] zfs_2_4: apply patch for #18366 (dedup=on data corruption)
Date: Fri, 26 Jun 2026 18:24:44 +0000
Message-ID: <535741.c4812322088@nixpkgs.nixlore.dev>
In-Reply-To: <535741@nixpkgs.nixlore.dev>
References: <535741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535741#issuecomment-4812322088
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535741 --additional-package zfs_2_4.tests`
Commit: `4eb94a328f82589b434ce99d76cc9639df227d37`

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- linuxKernel.packages.linux_5_10.zfs_2_4
- linuxKernel.packages.linux_5_15.zfs_2_4
- linuxKernel.packages.linux_6_1.zfs_2_4
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_12.zfs_2_4)
- linuxKernel.packages.linux_hardened.zfs_2_4 (linuxKernel.packages.linux_6_12_hardened.zfs_2_4)
- linuxKernel.packages.linux_6_18.zfs_2_4
- linuxKernel.packages.linux_6_6.zfs_2_4
- linuxKernel.packages.linux_7_0.zfs_2_4
- linuxPackages_xanmod.zfs_2_4 (linuxKernel.packages.linux_xanmod.zfs_2_4)
- linuxPackages_xanmod_latest.zfs_2_4 (linuxKernel.packages.linux_xanmod_latest.zfs_2_4, linuxPackages_xanmod_stable.zfs_2_4)
- linuxPackages_zen.zfs_2_4 (linuxKernel.packages.linux_zen.zfs_2_4)
- zfs_2_4
- zfs_2_4.tests.installer
- zfs_2_4.tests.series_2_4
