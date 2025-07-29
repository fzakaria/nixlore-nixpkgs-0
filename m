From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] Backport Nvidia driver updates for CVE-2025-23286
Date: Tue, 29 Jul 2025 19:41:40 +0000
Message-ID: <429436.c3133808330@nixpkgs.nixlore.dev>
In-Reply-To: <429436@nixpkgs.nixlore.dev>
References: <429436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429436#issuecomment-3133808330
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429436 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }'`
Commit: `ea66f28dbcc57c32431412eef611d7ff5b576ecf`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_dc_535
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy535.lib32

  :x: 24 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_dc_535
- linuxKernel.packages.linux_5_10.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_10.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_10.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_dc_535
- linuxKernel.packages.linux_latest_libre.nvidia_dc_535.bin
- linuxKernel.packages.linux_latest_libre.nvidia_dc_535.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_dc_535.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy535
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_libre.nvidia_dc_535
- linuxKernel.packages.linux_libre.nvidia_dc_535.bin
- linuxKernel.packages.linux_libre.nvidia_dc_535.firmware
- linuxKernel.packages.linux_libre.nvidia_dc_535.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_legacy535
- linuxKernel.packages.linux_libre.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_libre.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_legacy535.lib32

  :white_check_mark: 128 packages built:

- linuxKernel.packages.linux_5_10_hardened.nvidia_dc_535
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_15.nvidia_dc_535
- linuxKernel.packages.linux_5_15.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_15.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_15.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc_535
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_4.nvidia_dc_535
- linuxKernel.packages.linux_5_4.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_4.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_4.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_1.nvidia_dc_535
- linuxKernel.packages.linux_6_1.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_1.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_1.nvidia_dc_535.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_12.nvidia_dc_535
- linuxKernel.packages.linux_6_12.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_12.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_12.nvidia_dc_535.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_hardened.nvidia_dc_535 (linuxKernel.packages.linux_6_12_hardened.nvidia_dc_535)
- linuxKernel.packages.linux_hardened.nvidia_dc_535.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_dc_535.bin)
- linuxKernel.packages.linux_hardened.nvidia_dc_535.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_dc_535.firmware)
- linuxKernel.packages.linux_hardened.nvidia_dc_535.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_dc_535.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.lib32)
- linuxKernel.packages.linux_6_15.nvidia_dc_535
- linuxKernel.packages.linux_6_15.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_15.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_15.nvidia_dc_535.lib32
- linuxKernel.packages.linux_6_15.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_15.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_15.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_15.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_16.nvidia_dc_535
- linuxKernel.packages.linux_6_16.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_16.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_16.nvidia_dc_535.lib32
- linuxKernel.packages.linux_6_16.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_16.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_16.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_16.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_dc_535
- linuxKernel.packages.linux_6_1_hardened.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_dc_535.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_6.nvidia_dc_535
- linuxKernel.packages.linux_6_6.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_6.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_6.nvidia_dc_535.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_dc_535
- linuxKernel.packages.linux_6_6_hardened.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_dc_535.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_lqx.nvidia_dc_535
- linuxKernel.packages.linux_lqx.nvidia_dc_535.bin
- linuxKernel.packages.linux_lqx.nvidia_dc_535.firmware
- linuxKernel.packages.linux_lqx.nvidia_dc_535.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy535
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_xanmod.nvidia_dc_535
- linuxKernel.packages.linux_xanmod.nvidia_dc_535.bin
- linuxKernel.packages.linux_xanmod.nvidia_dc_535.firmware
- linuxKernel.packages.linux_xanmod.nvidia_dc_535.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc_535 (linuxKernel.packages.linux_xanmod_stable.nvidia_dc_535)
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc_535.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_dc_535.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc_535.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_dc_535.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc_535.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_dc_535.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.lib32)
- linuxKernel.packages.linux_zen.nvidia_dc_535
- linuxKernel.packages.linux_zen.nvidia_dc_535.bin
- linuxKernel.packages.linux_zen.nvidia_dc_535.firmware
- linuxKernel.packages.linux_zen.nvidia_dc_535.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_legacy535
- linuxKernel.packages.linux_zen.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_zen.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_legacy535.lib32
