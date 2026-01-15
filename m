From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.{legacy_535,dc_535}: update to 535.288.01
Date: Thu, 15 Jan 2026 22:41:49 +0000
Message-ID: <480489.c3757243418@nixpkgs.nixlore.dev>
In-Reply-To: <480489@nixpkgs.nixlore.dev>
References: <480489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480489#issuecomment-3757243418
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480489 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `ef73462fa4db5e24924f3aa98c105c19ea9315f8`

---
### `x86_64-linux`

  :white_check_mark: 89 packages built:

- linuxKernel.packages.linux_5_10.nvidia_dc_535
- linuxKernel.packages.linux_5_10.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_10.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_10.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_15.nvidia_dc_535
- linuxKernel.packages.linux_5_15.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_15.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_15.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.lib32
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
- linuxKernel.packages.linux_6_18.nvidia_dc_535
- linuxKernel.packages.linux_6_18.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_18.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_18.nvidia_dc_535.lib32
- linuxKernel.packages.linux_6_18.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_18.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_18.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_18.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_6.nvidia_dc_535
- linuxKernel.packages.linux_6_6.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_6.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_6.nvidia_dc_535.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.lib32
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
- nixpkgs-manual
