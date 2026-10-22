From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightgbm: 4.6.0 -> 4.7.0
Date: Thu, 22 Oct 2026 19:58:11 +0000
Message-ID: <564546.rc4352900888@nixpkgs.nixlore.dev>
In-Reply-To: <564546.rc4347963031@nixpkgs.nixlore.dev>
References: <564546@nixpkgs.nixlore.dev> <564546.rc4347963031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564546#discussion_r4352900888
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightgbm/package.nix b/pkgs/by-name/li/lightgbm/package.nix
> @@ -114,7 +114,13 @@ stdenv.mkDerivation (finalAttrs: {
>      pandoc
>    ];
>  
> -  buildInputs = [ gtest ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
> +  buildInputs = [
> +    gtest
> +  ]

Ah, that was a quote from the failing build logs. Thanks.
