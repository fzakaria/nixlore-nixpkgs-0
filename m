From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: 19 -> 21.0
Date: Tue, 12 Aug 2025 09:28:28 +0000
Message-ID: <432308.c3178518791@nixpkgs.nixlore.dev>
In-Reply-To: <432308@nixpkgs.nixlore.dev>
References: <432308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432308#issuecomment-3178518791
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432308`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/16902657282

---
### `x86_64-linux`

  :x: 25 packages failed to build:

- coccinelle
- cvehound
- cvehound.dist
- linuxKernel.packages.linux_5_10.drbd
- linuxPackages_5_10_hardened.drbd (linuxKernel.packages.linux_5_10_hardened.drbd)
- linuxKernel.packages.linux_5_15.drbd
- linuxPackages_5_15_hardened.drbd (linuxKernel.packages.linux_5_15_hardened.drbd)
- linuxKernel.packages.linux_5_4.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxPackages_hardened.drbd (linuxPackages_6_12_hardened.drbd)
- linuxKernel.packages.linux_6_15.drbd
- linuxPackages_latest.drbd (linuxKernel.packages.linux_6_16.drbd)
- linuxPackages_6_1_hardened.drbd (linuxKernel.packages.linux_6_1_hardened.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_6_6_hardened.drbd (linuxKernel.packages.linux_6_6_hardened.drbd)
- linuxPackages_latest-libre.drbd (linuxKernel.packages.linux_latest_libre.drbd)
- linuxPackages-libre.drbd (linuxKernel.packages.linux_libre.drbd)
- linuxPackages_lqx.drbd (linuxKernel.packages.linux_lqx.drbd)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

  :white_check_mark: 1 package built:

- owi

---
### `aarch64-linux`

  :x: 21 packages failed to build:

- coccinelle
- cvehound
- cvehound.dist
- linuxKernel.packages.linux_5_10.drbd
- linuxPackages_5_10_hardened.drbd (linuxKernel.packages.linux_5_10_hardened.drbd)
- linuxKernel.packages.linux_5_15.drbd
- linuxPackages_5_15_hardened.drbd (linuxKernel.packages.linux_5_15_hardened.drbd)
- linuxKernel.packages.linux_5_4.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxPackages_hardened.drbd (linuxPackages_6_12_hardened.drbd)
- linuxKernel.packages.linux_6_15.drbd
- linuxPackages_latest.drbd (linuxKernel.packages.linux_6_16.drbd)
- linuxPackages_6_1_hardened.drbd (linuxKernel.packages.linux_6_1_hardened.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_6_6_hardened.drbd (linuxKernel.packages.linux_6_6_hardened.drbd)
- linuxPackages_latest-libre.drbd (linuxKernel.packages.linux_latest_libre.drbd)
- linuxPackages-libre.drbd (linuxKernel.packages.linux_libre.drbd)
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

  :white_check_mark: 1 package built:

- owi

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- coccinelle
- cvehound
- cvehound.dist
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- coccinelle
- cvehound
- cvehound.dist
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches
