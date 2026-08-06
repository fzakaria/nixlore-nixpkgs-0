From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] low_latency_layer: init at 0.2.0
Date: Thu, 06 Aug 2026 19:12:51 +0000
Message-ID: <523475.rc3731346468@nixpkgs.nixlore.dev>
In-Reply-To: <523475.patch.b9ae31ea0e14@nixpkgs.nixlore.dev>
References: <523475@nixpkgs.nixlore.dev> <523475.patch.b9ae31ea0e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523475#discussion_r3731346468
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/low_latency_layer/package.nix b/pkgs/by-name/lo/low_latency_layer/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "A Vulkan layer that reduces latency by implementing both AMD and NVIDIA's latency reduction technologies.";
> +    longDescription = ''
> +      A C++23 implicit Vulkan layer that reduces click-to-photon latency by implementing both AMD and NVIDIA's latency reduction technologies.
> +      By providing hardware-agnostic implementations of the VK_NV_low_latency2 and VK_AMD_anti_lag device extensions, this layer brings Reflex and Anti-Lag capabilities to AMD and Intel GPUs. When paired with dxvk-nvapi to forward the relevant calls, it bypasses the need for official driver-level support.
> +      The layer also eliminates a hardware support disparity as considerably more applications support NVIDIA's Reflex than AMD's Anti-Lag.
> +      To use this in NixOS add this package to hardware.graphics.extraPackages.
> +    '';
> +    homepage = "https://github.com/Korthos-Software/low_latency_layer";

```suggestion
    homepage = "https://github.com/Korthos-Software/low_latency_layer";
    changelog = "https://github.com/Korthos-Software/low_latency_layer/releases/tag/${finalAttrs.version}";
```
