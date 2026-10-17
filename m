From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/cuda: document third-party pre-built CUDA binary cache
Date: Sat, 17 Oct 2026 11:36:19 +0000
Message-ID: <561684.rc4302517523@nixpkgs.nixlore.dev>
In-Reply-To: <561684.patch.1118dbf97b72@nixpkgs.nixlore.dev>
References: <561684@nixpkgs.nixlore.dev> <561684.patch.1118dbf97b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561684#discussion_r4302517523
X-GitHub-Login: hsjobeki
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
> +NVIDIA CUDA packages are generally unfree, so `cache.nixos.org` does not provide them. This same constraint applies to CUDA-enabled packages whose closures depend on proprietary NVIDIA software. This includes packages such as PyTorch and ONNX Runtime, which because of their large transitive closures, require considerable resources to build.

Cut filler words. Only one sentence per line. 

say the user observable effect plainly, then mention why: 

cache.nixos.org does not provide NVIDIA CUDA packages, because they are unfree. 
(Line break) 
This includes CUDA enabled packages such as
PyTorch and ONNX, because their require large amount of build capacity. (Or something like this) 

The idea is to invert the flow. State the user observable fact first, then say why.
