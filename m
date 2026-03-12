From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better NVIDIA defaults
Date: Thu, 12 Mar 2026 06:51:26 +0000
Message-ID: <498195.rc2922652462@nixpkgs.nixlore.dev>
In-Reply-To: <498195.rc2922649177@nixpkgs.nixlore.dev>
References: <498195@nixpkgs.nixlore.dev> <498195.rc2922649177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498195#discussion_r2922652462
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/graphics/nvidia.nix b/nixos/modules/hardware/facter/graphics/nvidia.nix
> @@ -0,0 +1,24 @@
> [...]
> +    # Companion modules that make all work smoothly
> +    boot.initrd.kernelModules = [
> +      "nvidia_drm"
> +      "nvidia_modeset"
> +      "nvidia_uvm"
> +    ];
> +
> +    hardware.nvidia.open = lib.versionAtLeast config.hardware.nvidia.package.version "560";

I think it should be possible to get this information with facter. Have to check.
