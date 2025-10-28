From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Tue, 28 Oct 2025 23:38:04 +0000
Message-ID: <437723.rc2471352166@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2466869007@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2466869007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2471352166
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
> @@ -2,93 +2,119 @@
> [...]
> +    "PREFIX=$(out)"
>    ];
>  
>    enableParallelBuilding = true;
>  
>    postFixup = ''
> -    moveToOutput lib/libnccl_static.a $dev
> +    moveToOutput lib/libnccl_static.a "$static"

Fixed in https://github.com/NixOS/nixpkgs/pull/456520
