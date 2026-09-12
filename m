From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/cuda: document third-party pre-built CUDA binary cache
Date: Sat, 12 Sep 2026 17:59:09 +0000
Message-ID: <561684.rc3997075253@nixpkgs.nixlore.dev>
In-Reply-To: <561684.patch.1118dbf97b72@nixpkgs.nixlore.dev>
References: <561684@nixpkgs.nixlore.dev> <561684.patch.1118dbf97b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561684#discussion_r3997075253
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -47,6 +47,27 @@ Certain CUDA capabilities are not targeted by default, including capabilities be
>  
>  The `cudaForwardCompat` boolean configuration option determines whether PTX support for future hardware is enabled.
>  
> +### Pre-built CUDA packages {#cuda-pre-built-packages}
> +
> +NVIDIA CUDA packages are generally unfree. `cache.nixos.org` does not normally provide pre-built store paths for them. This same constraint applies to CUDA-enabled packages whose closures depend on proprietary NVIDIA software. This includes packages such as PyTorch and MAGMA, which because of their large transitive closures, typically require considerable time and resources to build.
> +
> +Flox is [one of the providers](https://discourse.nixos.org/t/nix-flox-nvidia-opening-up-cuda-redistribution-on-nix/69189) that NVIDIA works with to redistribute CUDA libraries and runtime packages. Flox also distributes PyTorch, MAGMA, and other CUDA-enabled packages whose Nix store closures include proprietary NVIDIA software. This agreement allows Flox to publish pre-built store paths that are not normally available from `cache.nixos.org`.

```suggestion
Flox is [one of the providers](https://discourse.nixos.org/t/nix-flox-nvidia-opening-up-cuda-redistribution-on-nix/69189) that NVIDIA works with to redistribute CUDA libraries and runtime packages. Flox also distributes PyTorch and other CUDA-enabled packages whose Nix store closures include proprietary NVIDIA software.
```

You never mentioned an agreement, just that NVIDIA works with Flox, so it's odd to reference it directly.
