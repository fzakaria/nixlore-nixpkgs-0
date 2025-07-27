From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_535: 535.216.01 -> 535.261.03
Date: Sun, 27 Jul 2025 20:26:36 +0000
Message-ID: <428379.c3124707657@nixpkgs.nixlore.dev>
In-Reply-To: <428379@nixpkgs.nixlore.dev>
References: <428379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428379#issuecomment-3124707657
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428379 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `923a41ab44668d7c410d625796debac15406fad0`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy535.lib32

  :x: 8 packages failed to build:

- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy535
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_legacy535
- linuxKernel.packages.linux_libre.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_libre.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_legacy535.lib32

  :white_check_mark: 65 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.lib32)
- linuxKernel.packages.linux_6_15.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_15.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_15.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_15.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy535
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.lib32)
- linuxKernel.packages.linux_zen.nvidia_x11_legacy535
- linuxKernel.packages.linux_zen.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_zen.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_legacy535.lib32
- nixpkgs-manual
