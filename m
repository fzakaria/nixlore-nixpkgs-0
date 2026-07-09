From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 22:12:37 +0000
Message-ID: <539853.rc3555139493@nixpkgs.nixlore.dev>
In-Reply-To: <539853.patch.1d0579657427@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.patch.1d0579657427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3555139493
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
> @@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    propagatedNativeBuildInputs = [
> -    openmpCheckPhaseHook
> +    checkPhaseThreadLimitHook

Same here.
