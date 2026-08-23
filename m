From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.legacy_*: update kernel patches
Date: Sun, 23 Aug 2026 19:59:56 +0000
Message-ID: <555840.c5388162479@nixpkgs.nixlore.dev>
In-Reply-To: <555840@nixpkgs.nixlore.dev>
References: <555840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555840#issuecomment-5388162479
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555840 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `e0a9541e208a0a8d3385dedf1133789693229676`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- linuxKernel.packages.linux_7_1.nvidia_x11_legacy340
- linuxKernel.packages.linux_7_2.nvidia_x11_legacy340
- linuxKernel.packages.linux_7_2.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy340
- linuxKernel.packages.linux_zen.nvidia_x11_legacy340

  :white_check_mark: 3 packages built:

- linuxKernel.packages.linux_6_1.nvidia_x11_legacy340 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy340, linuxKernel.packages.linux_6_12.nvidia_x11_legacy340, linuxKernel.packages.linux_6_18.nvidia_x11_legacy340, linuxKernel.packages.linux_6_6.nvidia_x11_legacy340, linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy390, linuxKernel.packages.linux_6_12.nvidia_x11_legacy390, linuxKernel.packages.linux_6_18.nvidia_x11_legacy390, linuxKernel.packages.linux_6_6.nvidia_x11_legacy390, linuxKernel.packages.linux_7_1.nvidia_x11_legacy390, linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy390, linuxKernel.packages.linux_zen.nvidia_x11_legacy390)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy470, linuxKernel.packages.linux_6_12.nvidia_x11_legacy470, linuxKernel.packages.linux_6_18.nvidia_x11_legacy470, linuxKernel.packages.linux_6_6.nvidia_x11_legacy470, linuxKernel.packages.linux_7_1.nvidia_x11_legacy470, linuxKernel.packages.linux_7_2.nvidia_x11_legacy470, linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470, linuxKernel.packages.linux_zen.nvidia_x11_legacy470)
