From: "alextzulu" <alextzulu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Mon, 11 May 2026 20:17:32 +0000
Message-ID: <498612.rc3221872821@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3155029985@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3155029985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3221872821
X-GitHub-Login: alextzulu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -331,6 +331,14 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
> 
> +- [`hardware.nvidia.branch`](#opt-hardware.nvidia.branch) was added to select the NVIDIA driver branch; setting [`hardware.nvidia.package`](#opt-hardware.nvidia.package) overrides this.

Wait, are you saying that it's possible to use `package` without `config.boot.kernelPackages.nvidiaPackages`?

Prior to this commit in nvidia.nix it was  `default = config.boot.kernelPackages.nvidiaPackages` just like it is now.
