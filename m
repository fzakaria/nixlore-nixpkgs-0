From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octopus: 16.3 -> 16.4, add cuda and hip support
Date: Thu, 23 Jul 2026 12:29:05 +0000
Message-ID: <544827.rc3638065947@nixpkgs.nixlore.dev>
In-Reply-To: <544827.patch.d557d9c0914f@nixpkgs.nixlore.dev>
References: <544827@nixpkgs.nixlore.dev> <544827.patch.d557d9c0914f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544827#discussion_r3638065947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octopus/package.nix b/pkgs/by-name/oc/octopus/package.nix
> @@ -46,6 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
>      "testsuite"
>    ];
>  
> +  patches = [
> +    ./hipblas-hipDoubleComplex.patch
> +    ./cuda-nvtx3.patch
> +    ./gfortran-15-c-loc.patch

Can we try to upstream those?
