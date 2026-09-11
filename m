From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Fri, 11 Sep 2026 16:44:29 +0000
Message-ID: <562330.rc3991396689@nixpkgs.nixlore.dev>
In-Reply-To: <562330.patch.50b8a9f12151@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev> <562330.patch.50b8a9f12151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#discussion_r3991396689
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
> @@ -37,13 +37,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "aotriton${lib.optionalString (!anySupportedTargets) "-shim"}";
> -  version = "0.11.1b";
> +  version = "0.12b";

Aligns with pytorch v2.13.0 expectation. https://github.com/pytorch/pytorch/blob/v2.13.0/cmake/External/aotriton.cmake#L12
