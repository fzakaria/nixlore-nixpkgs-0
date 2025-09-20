From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk,nixos/amdvlk: drop
Date: Sat, 20 Sep 2025 21:21:52 +0000
Message-ID: <444693.rc2365834101@nixpkgs.nixlore.dev>
In-Reply-To: <444693.patch.a0201020e257@nixpkgs.nixlore.dev>
References: <444693@nixpkgs.nixlore.dev> <444693.patch.a0201020e257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444693#discussion_r2365834101
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -29,7 +29,7 @@
>  
>  - Convenience options for `amdgpu`, the open source driver for Radeon cards, are now available under [`hardware.amdgpu`](#opt-hardware.amdgpu.initrd.enable).
>  
> -- [AMDVLK](https://github.com/GPUOpen-Drivers/AMDVLK), AMD's open source Vulkan driver, is now available to be configured under the [`hardware.amdgpu.amdvlk`](#opt-hardware.amdgpu.amdvlk.enable) option.
> +- [AMDVLK](https://github.com/GPUOpen-Drivers/AMDVLK), AMD's open source Vulkan driver, is now available to be configured under the {option}`hardware.amdgpu.amdvlk` option.

IIRC you’re meant to use the redirects file to redirect these to the release notes where they were removed or something. Not sure exactly.
