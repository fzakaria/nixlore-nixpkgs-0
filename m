From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.beta: 575.51.02 -> 580.65.06
Date: Mon, 04 Aug 2025 21:31:46 +0000
Message-ID: <431023.c3152465567@nixpkgs.nixlore.dev>
In-Reply-To: <431023@nixpkgs.nixlore.dev>
References: <431023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431023#issuecomment-3152465567
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431023 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `8eab7d19b69fae2f4093e29f4b68948be48d7c91`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest_open

  :x: 20 packages failed to build:

- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11_latest
- linuxKernel.packages.linux_latest_libre.nvidia_x11_latest.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_latest_open
- linuxKernel.packages.linux_libre.nvidia_x11_beta
- linuxKernel.packages.linux_libre.nvidia_x11_beta.bin
- linuxKernel.packages.linux_libre.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_libre.nvidia_x11_latest
- linuxKernel.packages.linux_libre.nvidia_x11_latest.bin
- linuxKernel.packages.linux_libre.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_latest_open

  :white_check_mark: 171 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10.nvidia_x11_latest
- linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_15.nvidia_x11_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_latest
- linuxKernel.packages.linux_5_15.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_4.nvidia_x11_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11_latest
- linuxKernel.packages.linux_5_4.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_latest
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_12.nvidia_x11_beta
- linuxKernel.packages.linux_6_12.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_latest
- linuxKernel.packages.linux_6_12.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_latest_open
- linuxKernel.packages.linux_hardened.nvidia_x11_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_latest (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest)
- linuxKernel.packages.linux_hardened.nvidia_x11_latest.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_latest.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_15.nvidia_x11_beta
- linuxKernel.packages.linux_6_15.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_15.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_15.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_15.nvidia_x11_latest
- linuxKernel.packages.linux_6_15.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_15.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_15.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_15.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_16.nvidia_x11_beta
- linuxKernel.packages.linux_6_16.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_16.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_16.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_16.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_16.nvidia_x11_latest
- linuxKernel.packages.linux_6_16.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_16.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_16.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_6.nvidia_x11_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_latest
- linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_latest
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_latest_open
- linuxKernel.packages.linux_lqx.nvidia_x11_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11_latest
- linuxKernel.packages.linux_lqx.nvidia_x11_latest.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta_open)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest_open)
- linuxKernel.packages.linux_zen.nvidia_x11_beta
- linuxKernel.packages.linux_zen.nvidia_x11_beta.bin
- linuxKernel.packages.linux_zen.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_beta_open
- linuxKernel.packages.linux_zen.nvidia_x11_latest
- linuxKernel.packages.linux_zen.nvidia_x11_latest.bin
- linuxKernel.packages.linux_zen.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_latest_open
- nixpkgs-manual
