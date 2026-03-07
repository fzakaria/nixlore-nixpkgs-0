From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.flashinfer: 0.6.1 -> 0.6.4
Date: Sat, 07 Mar 2026 18:15:39 +0000
Message-ID: <495151.rc2900192323@nixpkgs.nixlore.dev>
In-Reply-To: <495151.patch.8f8587ec4509@nixpkgs.nixlore.dev>
References: <495151@nixpkgs.nixlore.dev> <495151.patch.8f8587ec4509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495151#discussion_r2900192323
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cuda-pathfinder/default.nix b/pkgs/development/python-modules/cuda-pathfinder/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    description = "one-stop solution for locating CUDA components";
> +    homepage = "https://github.com/NVIDIA/cuda-python/tree/main/cuda_pathfinder";
> +    changelog = "https://nvidia.github.io/cuda-python/cuda-pathfinder/${finalAttrs.version}/release/${finalAttrs.version}-notes.html";
> +    license = lib.licenses.unfreeRedistributable; # NVIDIA Proprietary Software

Is there one in lib.licenses for NVIDIA specifically that would work with https://github.com/NixOS/nixpkgs/blob/6dcaef816845f60e77d26a0ffa64454c64432059/pkgs/development/cuda-modules/_cuda/lib/cuda.nix#L116?
