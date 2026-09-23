From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Wed, 23 Sep 2026 16:52:59 +0000
Message-ID: <566223.c5798992129@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5798992129
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 566223`
Commit: [`9aacf9897857ee24cfa39e809cdfb91b5727e8c6`](https://github.com/NixOS/nixpkgs/commit/9aacf9897857ee24cfa39e809cdfb91b5727e8c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9aacf9897857ee24cfa39e809cdfb91b5727e8c6..pull/566223/head))
Merge: [`08a7081724a505e556c4657038230172e54b607a`](https://github.com/NixOS/nixpkgs/commit/08a7081724a505e556c4657038230172e54b607a)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/35878411373/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- nvidia-modprobe

  :x: 10 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_7_2.nvidia_x11_beta_open)
- linuxPackages_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_7_2.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open, linuxPackages_xanmod_stable.nvidia_x11_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)

  :white_check_mark: 30 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_stable_open (linuxKernel.packages.linux_5_10.nvidia_x11_production_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_stable_open (linuxKernel.packages.linux_5_15.nvidia_x11_production_open)
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_stable_open (linuxKernel.packages.linux_6_1.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_12.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_stable_open (linuxKernel.packages.linux_6_12.nvidia_x11_production_open)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_beta_open)
- linuxPackages.nvidia_x11_stable_open (linuxPackages.nvidia_x11_production_open)
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open)
- linuxPackages.nvidia_x11_latest_open (linuxKernel.packages.linux_6_18.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_stable_open (linuxKernel.packages.linux_6_6.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open
- linuxPackages_latest.nvidia_x11_stable_open (linuxPackages_latest.nvidia_x11_production_open)
- linuxPackages_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_7_2.nvidia_x11_latest_open)
- linuxPackages_xanmod.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open)
- linuxPackages_xanmod.nvidia_x11_stable_open (linuxPackages_xanmod.nvidia_x11_production_open)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_stable_open (linuxPackages_xanmod_latest.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open, linuxPackages_xanmod_stable.nvidia_x11_latest_open)
- linuxPackages_zen.nvidia_x11_stable_open (linuxPackages_zen.nvidia_x11_production_open, linuxKernel.packages.linux_zen.nvidia_x11_production_open)
- linuxPackages_zen.nvidia_x11_latest_open (linuxKernel.packages.linux_zen.nvidia_x11_latest_open)

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- nvidia-modprobe

  :x: 6 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_7_2.nvidia_x11_beta_open)
- linuxPackages_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_7_2.nvidia_x11_vulkan_beta_open)

  :white_check_mark: 22 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_stable_open (linuxKernel.packages.linux_5_10.nvidia_x11_production_open)
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_15.nvidia_x11_stable_open (linuxKernel.packages.linux_5_15.nvidia_x11_production_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_stable_open (linuxKernel.packages.linux_6_1.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_12.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_stable_open (linuxKernel.packages.linux_6_12.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_latest_open
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_beta_open)
- linuxPackages.nvidia_x11_latest_open (linuxKernel.packages.linux_6_18.nvidia_x11_latest_open)
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open)
- linuxPackages.nvidia_x11_stable_open (linuxPackages.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_stable_open (linuxKernel.packages.linux_6_6.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open
- linuxPackages_latest.nvidia_x11_stable_open (linuxPackages_latest.nvidia_x11_production_open, linuxKernel.packages.linux_7_2.nvidia_x11_production_open)
- linuxPackages_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_7_2.nvidia_x11_latest_open)
