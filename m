From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] linuxPackages.broadcom_sta: add fixes, patches for kernel 6.15, and security notices
Date: Tue, 15 Jul 2025 04:06:17 +0000
Message-ID: <425249.c3071817028@nixpkgs.nixlore.dev>
In-Reply-To: <425249@nixpkgs.nixlore.dev>
References: <425249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425249#issuecomment-3071817028
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm manually skipping the kernel packages that need to be built, both because I don't want to have to spend hours building them, but also because the last couple times I've had to build them they have a build failure. Note that those have usually been simply failing to build the kernel, not the broadcom_sta module.

nixpkgs-review was also run with `NIXPKGS_ALLOW_INSECURE=1`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425249 --skip-package-regex linuxKernel.packages.linux_(6_6|6_1|5_15|latest_libre|libre).broadcom_sta`
Commit: `cdbd3ea1aaf628e11e3ca334b8336898ece5ba1c`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.broadcom_sta

  :white_check_mark: 18 packages built:

- linuxKernel.packages.linux_5_10.broadcom_sta
- linuxKernel.packages.linux_5_10_hardened.broadcom_sta
- linuxKernel.packages.linux_5_15_hardened.broadcom_sta
- linuxKernel.packages.linux_5_4.broadcom_sta
- linuxKernel.packages.linux_6_12.broadcom_sta
- linuxKernel.packages.linux_hardened.broadcom_sta (linuxKernel.packages.linux_6_12_hardened.broadcom_sta)
- linuxKernel.packages.linux_6_13.broadcom_sta
- linuxKernel.packages.linux_6_13_hardened.broadcom_sta
- linuxKernel.packages.linux_6_14.broadcom_sta
- linuxKernel.packages.linux_6_14_hardened.broadcom_sta
- linuxKernel.packages.linux_6_15.broadcom_sta
- linuxKernel.packages.linux_6_1_hardened.broadcom_sta
- linuxKernel.packages.linux_6_6_hardened.broadcom_sta
- linuxKernel.packages.linux_ham.broadcom_sta
- linuxKernel.packages.linux_lqx.broadcom_sta
- linuxKernel.packages.linux_xanmod.broadcom_sta
- linuxKernel.packages.linux_xanmod_latest.broadcom_sta (linuxKernel.packages.linux_xanmod_stable.broadcom_sta)
- linuxKernel.packages.linux_zen.broadcom_sta
