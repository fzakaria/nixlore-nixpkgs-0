From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Mon, 16 Mar 2026 03:23:19 +0000
Message-ID: <498612.c4064812560@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4064812560
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498612 -p linuxPackages.nvidia_x11 -p linuxPackages.nvidia_x11.bin -p linuxPackages.nvidia_x11.firmware -p linuxPackages.nvidia_x11.modsrc -p linuxPackages.nvidia_x11_beta -p linuxPackages.nvidia_x11_beta.bin -p linuxPackages.nvidia_x11_beta.firmware -p linuxPackages.nvidia_x11_beta.modsrc -p linuxPackages.nvidia_x11_beta_open -p linuxPackages.nvidia_x11_latest -p linuxPackages.nvidia_x11_latest.bin -p linuxPackages.nvidia_x11_latest.firmware -p linuxPackages.nvidia_x11_latest.modsrc -p linuxPackages.nvidia_x11_latest_open -p egl-gbm -p egl-gbm.dev -p egl-wayland -p egl-wayland.dev -p egl-wayland2 -p egl-wayland2.dev -p egl-x11 -p egl-x11.dev`
Commit: [`57504d1083158d7ec5fa56c62cd64d40f490b5b0`](https://github.com/NixOS/nixpkgs/commit/57504d1083158d7ec5fa56c62cd64d40f490b5b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57504d1083158d7ec5fa56c62cd64d40f490b5b0..pull/498612/head))
Merge: [`d0e3f8eac6572a08c624c9cfc35eac5f180d11b7`](https://github.com/NixOS/nixpkgs/commit/d0e3f8eac6572a08c624c9cfc35eac5f180d11b7)

Logs: https://github.com/ShadowRZ/nixpkgs-review-gha/actions/runs/23126299602

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- egl-gbm
- egl-gbm.dev (egl-gbm.dev.dev)
- egl-wayland
- egl-wayland.dev (egl-wayland.dev.dev)
- egl-wayland2
- egl-wayland2.dev (egl-wayland2.dev.dev)
- egl-x11
- egl-x11.dev (egl-x11.dev.dev)
- linuxPackages.nvidia_x11
- linuxPackages.nvidia_x11.bin (linuxPackages.nvidia_x11.bin.bin, linuxPackages.nvidia_x11.bin.firmware, linuxPackages.nvidia_x11.bin.lib32, linuxPackages.nvidia_x11.bin.modsrc)
- linuxPackages.nvidia_x11.firmware (linuxPackages.nvidia_x11.firmware.bin, linuxPackages.nvidia_x11.firmware.firmware, linuxPackages.nvidia_x11.firmware.lib32, linuxPackages.nvidia_x11.firmware.modsrc)
- linuxPackages.nvidia_x11.lib32 (linuxPackages.nvidia_x11.lib32.bin, linuxPackages.nvidia_x11.lib32.firmware, linuxPackages.nvidia_x11.lib32.lib32, linuxPackages.nvidia_x11.lib32.modsrc)
- linuxPackages.nvidia_x11.modsrc (linuxPackages.nvidia_x11.modsrc.bin, linuxPackages.nvidia_x11.modsrc.firmware, linuxPackages.nvidia_x11.modsrc.lib32, linuxPackages.nvidia_x11.modsrc.modsrc)
- linuxPackages.nvidia_x11_beta
- linuxPackages.nvidia_x11_beta.bin (linuxPackages.nvidia_x11_beta.bin.bin, linuxPackages.nvidia_x11_beta.bin.firmware, linuxPackages.nvidia_x11_beta.bin.lib32, linuxPackages.nvidia_x11_beta.bin.modsrc)
- linuxPackages.nvidia_x11_beta.firmware (linuxPackages.nvidia_x11_beta.firmware.bin, linuxPackages.nvidia_x11_beta.firmware.firmware, linuxPackages.nvidia_x11_beta.firmware.lib32, linuxPackages.nvidia_x11_beta.firmware.modsrc)
- linuxPackages.nvidia_x11_beta.lib32 (linuxPackages.nvidia_x11_beta.lib32.bin, linuxPackages.nvidia_x11_beta.lib32.firmware, linuxPackages.nvidia_x11_beta.lib32.lib32, linuxPackages.nvidia_x11_beta.lib32.modsrc)
- linuxPackages.nvidia_x11_beta.modsrc (linuxPackages.nvidia_x11_beta.modsrc.bin, linuxPackages.nvidia_x11_beta.modsrc.firmware, linuxPackages.nvidia_x11_beta.modsrc.lib32, linuxPackages.nvidia_x11_beta.modsrc.modsrc)
- linuxPackages.nvidia_x11_beta_open
- linuxPackages.nvidia_x11_latest
- linuxPackages.nvidia_x11_latest.bin (linuxPackages.nvidia_x11_latest.bin.bin, linuxPackages.nvidia_x11_latest.bin.firmware, linuxPackages.nvidia_x11_latest.bin.lib32, linuxPackages.nvidia_x11_latest.bin.modsrc)
- linuxPackages.nvidia_x11_latest.firmware (linuxPackages.nvidia_x11_latest.firmware.bin, linuxPackages.nvidia_x11_latest.firmware.firmware, linuxPackages.nvidia_x11_latest.firmware.lib32, linuxPackages.nvidia_x11_latest.firmware.modsrc)
- linuxPackages.nvidia_x11_latest.lib32 (linuxPackages.nvidia_x11_latest.lib32.bin, linuxPackages.nvidia_x11_latest.lib32.firmware, linuxPackages.nvidia_x11_latest.lib32.lib32, linuxPackages.nvidia_x11_latest.lib32.modsrc)
- linuxPackages.nvidia_x11_latest.modsrc (linuxPackages.nvidia_x11_latest.modsrc.bin, linuxPackages.nvidia_x11_latest.modsrc.firmware, linuxPackages.nvidia_x11_latest.modsrc.lib32, linuxPackages.nvidia_x11_latest.modsrc.modsrc)
- linuxPackages.nvidia_x11_latest_open

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- egl-gbm
- egl-gbm.dev (egl-gbm.dev.dev)
- egl-wayland
- egl-wayland.dev (egl-wayland.dev.dev)
- egl-wayland2
- egl-wayland2.dev (egl-wayland2.dev.dev)
- egl-x11
- egl-x11.dev (egl-x11.dev.dev)
- linuxPackages.nvidia_x11
- linuxPackages.nvidia_x11.bin (linuxPackages.nvidia_x11.bin.bin, linuxPackages.nvidia_x11.bin.firmware, linuxPackages.nvidia_x11.bin.modsrc)
- linuxPackages.nvidia_x11.firmware (linuxPackages.nvidia_x11.firmware.bin, linuxPackages.nvidia_x11.firmware.firmware, linuxPackages.nvidia_x11.firmware.modsrc)
- linuxPackages.nvidia_x11.modsrc (linuxPackages.nvidia_x11.modsrc.bin, linuxPackages.nvidia_x11.modsrc.firmware, linuxPackages.nvidia_x11.modsrc.modsrc)
- linuxPackages.nvidia_x11_beta
- linuxPackages.nvidia_x11_beta.bin (linuxPackages.nvidia_x11_beta.bin.bin, linuxPackages.nvidia_x11_beta.bin.firmware, linuxPackages.nvidia_x11_beta.bin.modsrc)
- linuxPackages.nvidia_x11_beta.firmware (linuxPackages.nvidia_x11_beta.firmware.bin, linuxPackages.nvidia_x11_beta.firmware.firmware, linuxPackages.nvidia_x11_beta.firmware.modsrc)
- linuxPackages.nvidia_x11_beta.modsrc (linuxPackages.nvidia_x11_beta.modsrc.bin, linuxPackages.nvidia_x11_beta.modsrc.firmware, linuxPackages.nvidia_x11_beta.modsrc.modsrc)
- linuxPackages.nvidia_x11_beta_open
- linuxPackages.nvidia_x11_latest
- linuxPackages.nvidia_x11_latest.bin (linuxPackages.nvidia_x11_latest.bin.bin, linuxPackages.nvidia_x11_latest.bin.firmware, linuxPackages.nvidia_x11_latest.bin.modsrc)
- linuxPackages.nvidia_x11_latest.firmware (linuxPackages.nvidia_x11_latest.firmware.bin, linuxPackages.nvidia_x11_latest.firmware.firmware, linuxPackages.nvidia_x11_latest.firmware.modsrc)
- linuxPackages.nvidia_x11_latest.modsrc (linuxPackages.nvidia_x11_latest.modsrc.bin, linuxPackages.nvidia_x11_latest.modsrc.firmware, linuxPackages.nvidia_x11_latest.modsrc.modsrc)
- linuxPackages.nvidia_x11_latest_open
