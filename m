From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:20:24 +0000
Message-ID: <437723.rc2402912250@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.218fe975b3b3@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.218fe975b3b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402912250
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/libcublasmp.nix b/pkgs/development/cuda-modules/packages/libcublasmp.nix
> @@ -0,0 +1,38 @@
> [...]
> +      NVIDIA cuBLASMp is a high-performance, multi-process, GPU-accelerated library for distributed basic dense linear
> +      algebra.
> +
> +      cuBLASMp is compatible with 2D block-cyclic data layout and provides PBLAS-like C APIs.
> +    '';
> +    homepage = "https://docs.nvidia.com/cuda/cublasmp";
> +    changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes";
> +    license = [ _cuda.lib.licenses.math_sdk_sla ];

We handle conversion to a list, so just use whatever is more natural.
