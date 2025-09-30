From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nvidia driver backports [buildregression fix] [release-25.05]
Date: Tue, 30 Sep 2025 20:14:11 +0000
Message-ID: <447560.c3353651419@nixpkgs.nixlore.dev>
In-Reply-To: <447560@nixpkgs.nixlore.dev>
References: <447560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447560#issuecomment-3353651419
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447560`
Commit: `ffef948bf9db5077c5150d9988d01410a3b65598`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11, linuxPackages_latest-libre.nvidia_x11_beta, linuxPackages_latest-libre.nvidia_x11_latest, linuxPackages_latest-libre.nvidia_x11_production)
- linuxPackages_latest-libre.nvidia_x11.bin (linuxKernel.packages.linux_latest_libre.nvidia_x11.bin, linuxPackages_latest-libre.nvidia_x11_beta.bin, linuxPackages_latest-libre.nvidia_x11_latest.bin, linuxPackages_latest-libre.nvidia_x11_production.bin)
- linuxPackages_latest-libre.nvidia_x11.firmware (linuxKernel.packages.linux_latest_libre.nvidia_x11.firmware, linuxPackages_latest-libre.nvidia_x11_beta.firmware, linuxPackages_latest-libre.nvidia_x11_latest.firmware, linuxPackages_latest-libre.nvidia_x11_production.firmware)
- linuxPackages_latest-libre.nvidia_x11.lib32 (linuxKernel.packages.linux_latest_libre.nvidia_x11.lib32, linuxPackages_latest-libre.nvidia_x11_beta.lib32, linuxPackages_latest-libre.nvidia_x11_latest.lib32, linuxPackages_latest-libre.nvidia_x11_production.lib32)
- linuxPackages_latest-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open, linuxPackages_latest-libre.nvidia_x11_latest_open, linuxPackages_latest-libre.nvidia_x11_production_open, linuxPackages_latest-libre.nvidia_x11_stable_open)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11, linuxPackages-libre.nvidia_x11_beta, linuxPackages-libre.nvidia_x11_latest, linuxPackages-libre.nvidia_x11_production)
- linuxPackages-libre.nvidia_x11.bin (linuxKernel.packages.linux_libre.nvidia_x11.bin, linuxPackages-libre.nvidia_x11_beta.bin, linuxPackages-libre.nvidia_x11_latest.bin, linuxPackages-libre.nvidia_x11_production.bin)
- linuxPackages-libre.nvidia_x11.firmware (linuxKernel.packages.linux_libre.nvidia_x11.firmware, linuxPackages-libre.nvidia_x11_beta.firmware, linuxPackages-libre.nvidia_x11_latest.firmware, linuxPackages-libre.nvidia_x11_production.firmware)
- linuxPackages-libre.nvidia_x11.lib32 (linuxKernel.packages.linux_libre.nvidia_x11.lib32, linuxPackages-libre.nvidia_x11_beta.lib32, linuxPackages-libre.nvidia_x11_latest.lib32, linuxPackages-libre.nvidia_x11_production.lib32)
- linuxPackages-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_beta_open, linuxPackages-libre.nvidia_x11_latest_open, linuxPackages-libre.nvidia_x11_production_open, linuxPackages-libre.nvidia_x11_stable_open)
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 97 packages built:

- bottles
- bottles-unwrapped
- gl-gsync-demo
- gwe
- heroic
- libvibrant
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_beta, linuxKernel.packages.linux_5_10.nvidia_x11_latest, linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11.bin (linuxKernel.packages.linux_5_10.nvidia_x11_beta.bin, linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_10.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_beta.firmware, linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_beta.lib32, linuxKernel.packages.linux_5_10.nvidia_x11_latest.lib32, linuxKernel.packages.linux_5_10.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10.nvidia_x11_latest_open, linuxKernel.packages.linux_5_10.nvidia_x11_production_open, linuxKernel.packages.linux_5_10.nvidia_x11_stable_open)
- linuxPackages_5_10_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11, linuxPackages_5_10_hardened.nvidia_x11_beta, linuxPackages_5_10_hardened.nvidia_x11_latest, linuxPackages_5_10_hardened.nvidia_x11_production)
- linuxPackages_5_10_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.bin, linuxPackages_5_10_hardened.nvidia_x11_beta.bin, linuxPackages_5_10_hardened.nvidia_x11_latest.bin, linuxPackages_5_10_hardened.nvidia_x11_production.bin)
- linuxPackages_5_10_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.firmware, linuxPackages_5_10_hardened.nvidia_x11_beta.firmware, linuxPackages_5_10_hardened.nvidia_x11_latest.firmware, linuxPackages_5_10_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_10_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.lib32, linuxPackages_5_10_hardened.nvidia_x11_beta.lib32, linuxPackages_5_10_hardened.nvidia_x11_latest.lib32, linuxPackages_5_10_hardened.nvidia_x11_production.lib32)
- linuxPackages_5_10_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open, linuxPackages_5_10_hardened.nvidia_x11_latest_open, linuxPackages_5_10_hardened.nvidia_x11_production_open, linuxPackages_5_10_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_15.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11_beta, linuxKernel.packages.linux_5_15.nvidia_x11_latest, linuxKernel.packages.linux_5_15.nvidia_x11_production)
- linuxKernel.packages.linux_5_15.nvidia_x11.bin (linuxKernel.packages.linux_5_15.nvidia_x11_beta.bin, linuxKernel.packages.linux_5_15.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_15.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware (linuxKernel.packages.linux_5_15.nvidia_x11_beta.firmware, linuxKernel.packages.linux_5_15.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15.nvidia_x11_beta.lib32, linuxKernel.packages.linux_5_15.nvidia_x11_latest.lib32, linuxKernel.packages.linux_5_15.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_latest_open, linuxKernel.packages.linux_5_15.nvidia_x11_production_open, linuxKernel.packages.linux_5_15.nvidia_x11_stable_open)
- linuxPackages_5_15_hardened.nvidia_x11 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11, linuxPackages_5_15_hardened.nvidia_x11_beta, linuxPackages_5_15_hardened.nvidia_x11_latest, linuxPackages_5_15_hardened.nvidia_x11_production)
- linuxPackages_5_15_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.bin, linuxPackages_5_15_hardened.nvidia_x11_beta.bin, linuxPackages_5_15_hardened.nvidia_x11_latest.bin, linuxPackages_5_15_hardened.nvidia_x11_production.bin)
- linuxPackages_5_15_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.firmware, linuxPackages_5_15_hardened.nvidia_x11_beta.firmware, linuxPackages_5_15_hardened.nvidia_x11_latest.firmware, linuxPackages_5_15_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_15_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.lib32, linuxPackages_5_15_hardened.nvidia_x11_beta.lib32, linuxPackages_5_15_hardened.nvidia_x11_latest.lib32, linuxPackages_5_15_hardened.nvidia_x11_production.lib32)
- linuxPackages_5_15_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open, linuxPackages_5_15_hardened.nvidia_x11_latest_open, linuxPackages_5_15_hardened.nvidia_x11_production_open, linuxPackages_5_15_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_4.nvidia_x11 (linuxKernel.packages.linux_5_4.nvidia_x11_beta, linuxKernel.packages.linux_5_4.nvidia_x11_latest, linuxKernel.packages.linux_5_4.nvidia_x11_production)
- linuxKernel.packages.linux_5_4.nvidia_x11.bin (linuxKernel.packages.linux_5_4.nvidia_x11_beta.bin, linuxKernel.packages.linux_5_4.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_4.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware (linuxKernel.packages.linux_5_4.nvidia_x11_beta.firmware, linuxKernel.packages.linux_5_4.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_4.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_4.nvidia_x11.lib32 (linuxKernel.packages.linux_5_4.nvidia_x11_beta.lib32, linuxKernel.packages.linux_5_4.nvidia_x11_latest.lib32, linuxKernel.packages.linux_5_4.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open (linuxKernel.packages.linux_5_4.nvidia_x11_latest_open, linuxKernel.packages.linux_5_4.nvidia_x11_production_open, linuxKernel.packages.linux_5_4.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11_beta, linuxKernel.packages.linux_6_1.nvidia_x11_latest, linuxKernel.packages.linux_6_1.nvidia_x11_production)
- linuxKernel.packages.linux_6_1.nvidia_x11.bin (linuxKernel.packages.linux_6_1.nvidia_x11_beta.bin, linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_1.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_beta.firmware, linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11_beta.lib32, linuxKernel.packages.linux_6_1.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_1.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1.nvidia_x11_latest_open, linuxKernel.packages.linux_6_1.nvidia_x11_production_open, linuxKernel.packages.linux_6_1.nvidia_x11_stable_open)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_12.nvidia_x11, linuxPackages.nvidia_x11_beta, linuxPackages.nvidia_x11_latest, linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11.bin (linuxKernel.packages.linux_6_12.nvidia_x11.bin, linuxPackages.nvidia_x11_beta.bin, linuxPackages.nvidia_x11_latest.bin, linuxPackages.nvidia_x11_production.bin)
- linuxPackages.nvidia_x11.firmware (linuxKernel.packages.linux_6_12.nvidia_x11.firmware, linuxPackages.nvidia_x11_beta.firmware, linuxPackages.nvidia_x11_latest.firmware, linuxPackages.nvidia_x11_production.firmware)
- linuxPackages.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11.lib32, linuxPackages.nvidia_x11_beta.lib32, linuxPackages.nvidia_x11_latest.lib32, linuxPackages.nvidia_x11_production.lib32)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12.nvidia_x11_beta_open, linuxPackages.nvidia_x11_latest_open, linuxPackages.nvidia_x11_production_open, linuxPackages.nvidia_x11_stable_open)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_6_12_hardened.nvidia_x11, linuxPackages_hardened.nvidia_x11_beta, linuxPackages_hardened.nvidia_x11_latest, linuxPackages_hardened.nvidia_x11_production)
- linuxPackages_hardened.nvidia_x11.bin (linuxPackages_6_12_hardened.nvidia_x11.bin, linuxPackages_hardened.nvidia_x11_beta.bin, linuxPackages_hardened.nvidia_x11_latest.bin, linuxPackages_hardened.nvidia_x11_production.bin)
- linuxPackages_hardened.nvidia_x11.firmware (linuxPackages_6_12_hardened.nvidia_x11.firmware, linuxPackages_hardened.nvidia_x11_beta.firmware, linuxPackages_hardened.nvidia_x11_latest.firmware, linuxPackages_hardened.nvidia_x11_production.firmware)
- linuxPackages_hardened.nvidia_x11.lib32 (linuxPackages_6_12_hardened.nvidia_x11.lib32, linuxPackages_hardened.nvidia_x11_beta.lib32, linuxPackages_hardened.nvidia_x11_latest.lib32, linuxPackages_hardened.nvidia_x11_production.lib32)
- linuxPackages_hardened.nvidia_x11_beta_open (linuxPackages_6_12_hardened.nvidia_x11_beta_open, linuxPackages_hardened.nvidia_x11_latest_open, linuxPackages_hardened.nvidia_x11_production_open, linuxPackages_hardened.nvidia_x11_stable_open)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_16.nvidia_x11, linuxPackages_latest.nvidia_x11_beta, linuxPackages_latest.nvidia_x11_latest, linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11.bin (linuxKernel.packages.linux_6_16.nvidia_x11.bin, linuxPackages_latest.nvidia_x11_beta.bin, linuxPackages_latest.nvidia_x11_latest.bin, linuxPackages_latest.nvidia_x11_production.bin)
- linuxPackages_latest.nvidia_x11.firmware (linuxKernel.packages.linux_6_16.nvidia_x11.firmware, linuxPackages_latest.nvidia_x11_beta.firmware, linuxPackages_latest.nvidia_x11_latest.firmware, linuxPackages_latest.nvidia_x11_production.firmware)
- linuxPackages_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_6_16.nvidia_x11.lib32, linuxPackages_latest.nvidia_x11_beta.lib32, linuxPackages_latest.nvidia_x11_latest.lib32, linuxPackages_latest.nvidia_x11_production.lib32)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_6_16.nvidia_x11_beta_open, linuxPackages_latest.nvidia_x11_latest_open, linuxPackages_latest.nvidia_x11_production_open, linuxPackages_latest.nvidia_x11_stable_open)
- linuxPackages_6_1_hardened.nvidia_x11 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11, linuxPackages_6_1_hardened.nvidia_x11_beta, linuxPackages_6_1_hardened.nvidia_x11_latest, linuxPackages_6_1_hardened.nvidia_x11_production)
- linuxPackages_6_1_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.bin, linuxPackages_6_1_hardened.nvidia_x11_beta.bin, linuxPackages_6_1_hardened.nvidia_x11_latest.bin, linuxPackages_6_1_hardened.nvidia_x11_production.bin)
- linuxPackages_6_1_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.firmware, linuxPackages_6_1_hardened.nvidia_x11_beta.firmware, linuxPackages_6_1_hardened.nvidia_x11_latest.firmware, linuxPackages_6_1_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_1_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.lib32, linuxPackages_6_1_hardened.nvidia_x11_beta.lib32, linuxPackages_6_1_hardened.nvidia_x11_latest.lib32, linuxPackages_6_1_hardened.nvidia_x11_production.lib32)
- linuxPackages_6_1_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta_open, linuxPackages_6_1_hardened.nvidia_x11_latest_open, linuxPackages_6_1_hardened.nvidia_x11_production_open, linuxPackages_6_1_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_6.nvidia_x11 (linuxKernel.packages.linux_6_6.nvidia_x11_beta, linuxKernel.packages.linux_6_6.nvidia_x11_latest, linuxKernel.packages.linux_6_6.nvidia_x11_production)
- linuxKernel.packages.linux_6_6.nvidia_x11.bin (linuxKernel.packages.linux_6_6.nvidia_x11_beta.bin, linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_6.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_beta.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32 (linuxKernel.packages.linux_6_6.nvidia_x11_beta.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open (linuxKernel.packages.linux_6_6.nvidia_x11_latest_open, linuxKernel.packages.linux_6_6.nvidia_x11_production_open, linuxKernel.packages.linux_6_6.nvidia_x11_stable_open)
- linuxPackages_6_6_hardened.nvidia_x11 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11, linuxPackages_6_6_hardened.nvidia_x11_beta, linuxPackages_6_6_hardened.nvidia_x11_latest, linuxPackages_6_6_hardened.nvidia_x11_production)
- linuxPackages_6_6_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.bin, linuxPackages_6_6_hardened.nvidia_x11_beta.bin, linuxPackages_6_6_hardened.nvidia_x11_latest.bin, linuxPackages_6_6_hardened.nvidia_x11_production.bin)
- linuxPackages_6_6_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.firmware, linuxPackages_6_6_hardened.nvidia_x11_beta.firmware, linuxPackages_6_6_hardened.nvidia_x11_latest.firmware, linuxPackages_6_6_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_6_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.lib32, linuxPackages_6_6_hardened.nvidia_x11_beta.lib32, linuxPackages_6_6_hardened.nvidia_x11_latest.lib32, linuxPackages_6_6_hardened.nvidia_x11_production.lib32)
- linuxPackages_6_6_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta_open, linuxPackages_6_6_hardened.nvidia_x11_latest_open, linuxPackages_6_6_hardened.nvidia_x11_production_open, linuxPackages_6_6_hardened.nvidia_x11_stable_open)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11, linuxPackages_lqx.nvidia_x11_beta, linuxPackages_lqx.nvidia_x11_latest, linuxPackages_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11.bin (linuxKernel.packages.linux_lqx.nvidia_x11.bin, linuxPackages_lqx.nvidia_x11_beta.bin, linuxPackages_lqx.nvidia_x11_latest.bin, linuxPackages_lqx.nvidia_x11_production.bin)
- linuxPackages_lqx.nvidia_x11.firmware (linuxKernel.packages.linux_lqx.nvidia_x11.firmware, linuxPackages_lqx.nvidia_x11_beta.firmware, linuxPackages_lqx.nvidia_x11_latest.firmware, linuxPackages_lqx.nvidia_x11_production.firmware)
- linuxPackages_lqx.nvidia_x11.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11.lib32, linuxPackages_lqx.nvidia_x11_beta.lib32, linuxPackages_lqx.nvidia_x11_latest.lib32, linuxPackages_lqx.nvidia_x11_production.lib32)
- linuxPackages_lqx.nvidia_x11_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_beta_open, linuxPackages_lqx.nvidia_x11_latest_open, linuxPackages_lqx.nvidia_x11_production_open, linuxPackages_lqx.nvidia_x11_stable_open)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11, linuxPackages_xanmod.nvidia_x11_beta, linuxPackages_xanmod.nvidia_x11_latest, linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11.bin (linuxKernel.packages.linux_xanmod.nvidia_x11.bin, linuxPackages_xanmod.nvidia_x11_beta.bin, linuxPackages_xanmod.nvidia_x11_latest.bin, linuxPackages_xanmod.nvidia_x11_production.bin)
- linuxPackages_xanmod.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11.firmware, linuxPackages_xanmod.nvidia_x11_beta.firmware, linuxPackages_xanmod.nvidia_x11_latest.firmware, linuxPackages_xanmod.nvidia_x11_production.firmware)
- linuxPackages_xanmod.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11.lib32, linuxPackages_xanmod.nvidia_x11_beta.lib32, linuxPackages_xanmod.nvidia_x11_latest.lib32, linuxPackages_xanmod.nvidia_x11_production.lib32)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open, linuxPackages_xanmod.nvidia_x11_latest_open, linuxPackages_xanmod.nvidia_x11_production_open, linuxPackages_xanmod.nvidia_x11_stable_open)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11, linuxPackages_xanmod_latest.nvidia_x11_beta, linuxPackages_xanmod_latest.nvidia_x11_latest, linuxPackages_xanmod_latest.nvidia_x11_production, linuxPackages_xanmod_stable.nvidia_x11, linuxPackages_xanmod_stable.nvidia_x11_beta, linuxPackages_xanmod_stable.nvidia_x11_latest, linuxPackages_xanmod_stable.nvidia_x11_production)
- linuxPackages_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin, linuxPackages_xanmod_latest.nvidia_x11_beta.bin, linuxPackages_xanmod_latest.nvidia_x11_latest.bin, linuxPackages_xanmod_latest.nvidia_x11_production.bin, linuxPackages_xanmod_stable.nvidia_x11.bin, linuxPackages_xanmod_stable.nvidia_x11_beta.bin, linuxPackages_xanmod_stable.nvidia_x11_latest.bin, linuxPackages_xanmod_stable.nvidia_x11_production.bin)
- linuxPackages_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware, linuxPackages_xanmod_latest.nvidia_x11_beta.firmware, linuxPackages_xanmod_latest.nvidia_x11_latest.firmware, linuxPackages_xanmod_latest.nvidia_x11_production.firmware, linuxPackages_xanmod_stable.nvidia_x11.firmware, linuxPackages_xanmod_stable.nvidia_x11_beta.firmware, linuxPackages_xanmod_stable.nvidia_x11_latest.firmware, linuxPackages_xanmod_stable.nvidia_x11_production.firmware)
- linuxPackages_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32, linuxPackages_xanmod_latest.nvidia_x11_beta.lib32, linuxPackages_xanmod_latest.nvidia_x11_latest.lib32, linuxPackages_xanmod_latest.nvidia_x11_production.lib32, linuxPackages_xanmod_stable.nvidia_x11.lib32, linuxPackages_xanmod_stable.nvidia_x11_beta.lib32, linuxPackages_xanmod_stable.nvidia_x11_latest.lib32, linuxPackages_xanmod_stable.nvidia_x11_production.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open, linuxPackages_xanmod_latest.nvidia_x11_latest_open, linuxPackages_xanmod_latest.nvidia_x11_production_open, linuxPackages_xanmod_latest.nvidia_x11_stable_open, linuxPackages_xanmod_stable.nvidia_x11_beta_open, linuxPackages_xanmod_stable.nvidia_x11_latest_open, linuxPackages_xanmod_stable.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11, linuxPackages_zen.nvidia_x11_beta, linuxPackages_zen.nvidia_x11_latest, linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11.bin (linuxKernel.packages.linux_zen.nvidia_x11.bin, linuxPackages_zen.nvidia_x11_beta.bin, linuxPackages_zen.nvidia_x11_latest.bin, linuxPackages_zen.nvidia_x11_production.bin)
- linuxPackages_zen.nvidia_x11.firmware (linuxKernel.packages.linux_zen.nvidia_x11.firmware, linuxPackages_zen.nvidia_x11_beta.firmware, linuxPackages_zen.nvidia_x11_latest.firmware, linuxPackages_zen.nvidia_x11_production.firmware)
- linuxPackages_zen.nvidia_x11.lib32 (linuxKernel.packages.linux_zen.nvidia_x11.lib32, linuxPackages_zen.nvidia_x11_beta.lib32, linuxPackages_zen.nvidia_x11_latest.lib32, linuxPackages_zen.nvidia_x11_production.lib32)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open, linuxPackages_zen.nvidia_x11_latest_open, linuxPackages_zen.nvidia_x11_production_open, linuxPackages_zen.nvidia_x11_stable_open)
- mangohud
- mangohud.doc
- mangohud.man
- mangojuice
- monitor
- nvfancontrol
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xfce.xfce4-sensors-plugin

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- linuxKernel.packages.linux_5_4.nvidia_x11 (linuxKernel.packages.linux_5_4.nvidia_x11_beta, linuxKernel.packages.linux_5_4.nvidia_x11_latest, linuxKernel.packages.linux_5_4.nvidia_x11_production)
- linuxKernel.packages.linux_5_4.nvidia_x11.bin (linuxKernel.packages.linux_5_4.nvidia_x11_beta.bin, linuxKernel.packages.linux_5_4.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_4.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware (linuxKernel.packages.linux_5_4.nvidia_x11_beta.firmware, linuxKernel.packages.linux_5_4.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_4.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open (linuxKernel.packages.linux_5_4.nvidia_x11_latest_open, linuxKernel.packages.linux_5_4.nvidia_x11_production_open, linuxKernel.packages.linux_5_4.nvidia_x11_stable_open)
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11, linuxPackages_latest-libre.nvidia_x11_beta, linuxPackages_latest-libre.nvidia_x11_latest, linuxPackages_latest-libre.nvidia_x11_production)
- linuxPackages_latest-libre.nvidia_x11.bin (linuxKernel.packages.linux_latest_libre.nvidia_x11.bin, linuxPackages_latest-libre.nvidia_x11_beta.bin, linuxPackages_latest-libre.nvidia_x11_latest.bin, linuxPackages_latest-libre.nvidia_x11_production.bin)
- linuxPackages_latest-libre.nvidia_x11.firmware (linuxKernel.packages.linux_latest_libre.nvidia_x11.firmware, linuxPackages_latest-libre.nvidia_x11_beta.firmware, linuxPackages_latest-libre.nvidia_x11_latest.firmware, linuxPackages_latest-libre.nvidia_x11_production.firmware)
- linuxPackages_latest-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open, linuxPackages_latest-libre.nvidia_x11_latest_open, linuxPackages_latest-libre.nvidia_x11_production_open, linuxPackages_latest-libre.nvidia_x11_stable_open)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11, linuxPackages-libre.nvidia_x11_beta, linuxPackages-libre.nvidia_x11_latest, linuxPackages-libre.nvidia_x11_production)
- linuxPackages-libre.nvidia_x11.bin (linuxKernel.packages.linux_libre.nvidia_x11.bin, linuxPackages-libre.nvidia_x11_beta.bin, linuxPackages-libre.nvidia_x11_latest.bin, linuxPackages-libre.nvidia_x11_production.bin)
- linuxPackages-libre.nvidia_x11.firmware (linuxKernel.packages.linux_libre.nvidia_x11.firmware, linuxPackages-libre.nvidia_x11_beta.firmware, linuxPackages-libre.nvidia_x11_latest.firmware, linuxPackages-libre.nvidia_x11_production.firmware)
- linuxPackages-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_beta_open, linuxPackages-libre.nvidia_x11_latest_open, linuxPackages-libre.nvidia_x11_production_open, linuxPackages-libre.nvidia_x11_stable_open)
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 61 packages built:

- bottles
- bottles-unwrapped
- bumblebee
- gl-gsync-demo
- gwe
- libvibrant
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_beta, linuxKernel.packages.linux_5_10.nvidia_x11_latest, linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11.bin (linuxKernel.packages.linux_5_10.nvidia_x11_beta.bin, linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_10.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_beta.firmware, linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10.nvidia_x11_latest_open, linuxKernel.packages.linux_5_10.nvidia_x11_production_open, linuxKernel.packages.linux_5_10.nvidia_x11_stable_open)
- linuxPackages_5_10_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11, linuxPackages_5_10_hardened.nvidia_x11_beta, linuxPackages_5_10_hardened.nvidia_x11_latest, linuxPackages_5_10_hardened.nvidia_x11_production)
- linuxPackages_5_10_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.bin, linuxPackages_5_10_hardened.nvidia_x11_beta.bin, linuxPackages_5_10_hardened.nvidia_x11_latest.bin, linuxPackages_5_10_hardened.nvidia_x11_production.bin)
- linuxPackages_5_10_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.firmware, linuxPackages_5_10_hardened.nvidia_x11_beta.firmware, linuxPackages_5_10_hardened.nvidia_x11_latest.firmware, linuxPackages_5_10_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_10_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open, linuxPackages_5_10_hardened.nvidia_x11_latest_open, linuxPackages_5_10_hardened.nvidia_x11_production_open, linuxPackages_5_10_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_15.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11_beta, linuxKernel.packages.linux_5_15.nvidia_x11_latest, linuxKernel.packages.linux_5_15.nvidia_x11_production)
- linuxKernel.packages.linux_5_15.nvidia_x11.bin (linuxKernel.packages.linux_5_15.nvidia_x11_beta.bin, linuxKernel.packages.linux_5_15.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_15.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware (linuxKernel.packages.linux_5_15.nvidia_x11_beta.firmware, linuxKernel.packages.linux_5_15.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_latest_open, linuxKernel.packages.linux_5_15.nvidia_x11_production_open, linuxKernel.packages.linux_5_15.nvidia_x11_stable_open)
- linuxPackages_5_15_hardened.nvidia_x11 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11, linuxPackages_5_15_hardened.nvidia_x11_beta, linuxPackages_5_15_hardened.nvidia_x11_latest, linuxPackages_5_15_hardened.nvidia_x11_production)
- linuxPackages_5_15_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.bin, linuxPackages_5_15_hardened.nvidia_x11_beta.bin, linuxPackages_5_15_hardened.nvidia_x11_latest.bin, linuxPackages_5_15_hardened.nvidia_x11_production.bin)
- linuxPackages_5_15_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.firmware, linuxPackages_5_15_hardened.nvidia_x11_beta.firmware, linuxPackages_5_15_hardened.nvidia_x11_latest.firmware, linuxPackages_5_15_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_15_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open, linuxPackages_5_15_hardened.nvidia_x11_latest_open, linuxPackages_5_15_hardened.nvidia_x11_production_open, linuxPackages_5_15_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11_beta, linuxKernel.packages.linux_6_1.nvidia_x11_latest, linuxKernel.packages.linux_6_1.nvidia_x11_production)
- linuxKernel.packages.linux_6_1.nvidia_x11.bin (linuxKernel.packages.linux_6_1.nvidia_x11_beta.bin, linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_1.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_beta.firmware, linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1.nvidia_x11_latest_open, linuxKernel.packages.linux_6_1.nvidia_x11_production_open, linuxKernel.packages.linux_6_1.nvidia_x11_stable_open)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_12.nvidia_x11, linuxPackages.nvidia_x11_beta, linuxPackages.nvidia_x11_latest, linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11.bin (linuxKernel.packages.linux_6_12.nvidia_x11.bin, linuxPackages.nvidia_x11_beta.bin, linuxPackages.nvidia_x11_latest.bin, linuxPackages.nvidia_x11_production.bin)
- linuxPackages.nvidia_x11.firmware (linuxKernel.packages.linux_6_12.nvidia_x11.firmware, linuxPackages.nvidia_x11_beta.firmware, linuxPackages.nvidia_x11_latest.firmware, linuxPackages.nvidia_x11_production.firmware)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12.nvidia_x11_beta_open, linuxPackages.nvidia_x11_latest_open, linuxPackages.nvidia_x11_production_open, linuxPackages.nvidia_x11_stable_open)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_6_12_hardened.nvidia_x11, linuxPackages_hardened.nvidia_x11_beta, linuxPackages_hardened.nvidia_x11_latest, linuxPackages_hardened.nvidia_x11_production)
- linuxPackages_hardened.nvidia_x11.bin (linuxPackages_6_12_hardened.nvidia_x11.bin, linuxPackages_hardened.nvidia_x11_beta.bin, linuxPackages_hardened.nvidia_x11_latest.bin, linuxPackages_hardened.nvidia_x11_production.bin)
- linuxPackages_hardened.nvidia_x11.firmware (linuxPackages_6_12_hardened.nvidia_x11.firmware, linuxPackages_hardened.nvidia_x11_beta.firmware, linuxPackages_hardened.nvidia_x11_latest.firmware, linuxPackages_hardened.nvidia_x11_production.firmware)
- linuxPackages_hardened.nvidia_x11_beta_open (linuxPackages_6_12_hardened.nvidia_x11_beta_open, linuxPackages_hardened.nvidia_x11_latest_open, linuxPackages_hardened.nvidia_x11_production_open, linuxPackages_hardened.nvidia_x11_stable_open)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_16.nvidia_x11, linuxPackages_latest.nvidia_x11_beta, linuxPackages_latest.nvidia_x11_latest, linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11.bin (linuxKernel.packages.linux_6_16.nvidia_x11.bin, linuxPackages_latest.nvidia_x11_beta.bin, linuxPackages_latest.nvidia_x11_latest.bin, linuxPackages_latest.nvidia_x11_production.bin)
- linuxPackages_latest.nvidia_x11.firmware (linuxKernel.packages.linux_6_16.nvidia_x11.firmware, linuxPackages_latest.nvidia_x11_beta.firmware, linuxPackages_latest.nvidia_x11_latest.firmware, linuxPackages_latest.nvidia_x11_production.firmware)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_6_16.nvidia_x11_beta_open, linuxPackages_latest.nvidia_x11_latest_open, linuxPackages_latest.nvidia_x11_production_open, linuxPackages_latest.nvidia_x11_stable_open)
- linuxPackages_6_1_hardened.nvidia_x11 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11, linuxPackages_6_1_hardened.nvidia_x11_beta, linuxPackages_6_1_hardened.nvidia_x11_latest, linuxPackages_6_1_hardened.nvidia_x11_production)
- linuxPackages_6_1_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.bin, linuxPackages_6_1_hardened.nvidia_x11_beta.bin, linuxPackages_6_1_hardened.nvidia_x11_latest.bin, linuxPackages_6_1_hardened.nvidia_x11_production.bin)
- linuxPackages_6_1_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.firmware, linuxPackages_6_1_hardened.nvidia_x11_beta.firmware, linuxPackages_6_1_hardened.nvidia_x11_latest.firmware, linuxPackages_6_1_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_1_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta_open, linuxPackages_6_1_hardened.nvidia_x11_latest_open, linuxPackages_6_1_hardened.nvidia_x11_production_open, linuxPackages_6_1_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_6.nvidia_x11 (linuxKernel.packages.linux_6_6.nvidia_x11_beta, linuxKernel.packages.linux_6_6.nvidia_x11_latest, linuxKernel.packages.linux_6_6.nvidia_x11_production)
- linuxKernel.packages.linux_6_6.nvidia_x11.bin (linuxKernel.packages.linux_6_6.nvidia_x11_beta.bin, linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_6.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_beta.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open (linuxKernel.packages.linux_6_6.nvidia_x11_latest_open, linuxKernel.packages.linux_6_6.nvidia_x11_production_open, linuxKernel.packages.linux_6_6.nvidia_x11_stable_open)
- linuxPackages_6_6_hardened.nvidia_x11 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11, linuxPackages_6_6_hardened.nvidia_x11_beta, linuxPackages_6_6_hardened.nvidia_x11_latest, linuxPackages_6_6_hardened.nvidia_x11_production)
- linuxPackages_6_6_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.bin, linuxPackages_6_6_hardened.nvidia_x11_beta.bin, linuxPackages_6_6_hardened.nvidia_x11_latest.bin, linuxPackages_6_6_hardened.nvidia_x11_production.bin)
- linuxPackages_6_6_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.firmware, linuxPackages_6_6_hardened.nvidia_x11_beta.firmware, linuxPackages_6_6_hardened.nvidia_x11_latest.firmware, linuxPackages_6_6_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_6_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta_open, linuxPackages_6_6_hardened.nvidia_x11_latest_open, linuxPackages_6_6_hardened.nvidia_x11_production_open, linuxPackages_6_6_hardened.nvidia_x11_stable_open)
- mangohud
- mangohud.doc
- mangohud.man
- mangojuice
- monitor
- nvfancontrol
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xfce.xfce4-sensors-plugin

---

Error logs: `x86_64-linux`

xpraWithNvenc
<pre>
/nix/store/m3n0h7646c7qwf6dbvdqhslmxmv2dg3z-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/m3n0h7646c7qwf6dbvdqhslmxmv2dg3z-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/m3n0h7646c7qwf6dbvdqhslmxmv2dg3z-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/m3n0h7646c7qwf6dbvdqhslmxmv2dg3z-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/m3n0h7646c7qwf6dbvdqhslmxmv2dg3z-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/m3n0h7646c7qwf6dbvdqhslmxmv2dg3z-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/m3n0h7646c7qwf6dbvdqhslmxmv2dg3z-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/m3n0h7646c7qwf6dbvdqhslmxmv2dg3z-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/XRGB_to_YUV444.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

---

Error logs: `aarch64-linux`

xpraWithNvenc
<pre>
/nix/store/sh3sjmgq543lfpjsq3dc0ksb6ckvhpdi-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/sh3sjmgq543lfpjsq3dc0ksb6ckvhpdi-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/sh3sjmgq543lfpjsq3dc0ksb6ckvhpdi-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/sh3sjmgq543lfpjsq3dc0ksb6ckvhpdi-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/sh3sjmgq543lfpjsq3dc0ksb6ckvhpdi-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/sh3sjmgq543lfpjsq3dc0ksb6ckvhpdi-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/sh3sjmgq543lfpjsq3dc0ksb6ckvhpdi-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/sh3sjmgq543lfpjsq3dc0ksb6ckvhpdi-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/RGBA_to_RGBAP.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
