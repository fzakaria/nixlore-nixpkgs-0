From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: 3.3.1 -> 3.4.0
Date: Sat, 09 Aug 2025 20:16:44 +0000
Message-ID: <432046.rc2264952369@nixpkgs.nixlore.dev>
In-Reply-To: <432046.patch.ce750b1f3419@nixpkgs.nixlore.dev>
References: <432046@nixpkgs.nixlore.dev> <432046.patch.ce750b1f3419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432046#discussion_r2264952369
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
> @@ -65,7 +65,7 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "triton-llvm";
> -  version = "21.0.0-git"; # See https://github.com/llvm/llvm-project/blob/main/cmake/Modules/LLVMVersion.cmake
> +  version = "21.0.0-unstable-2025-06-10"; # See https://github.com/llvm/llvm-project/blob/main/cmake/Modules/LLVMVersion.cmake

Nice catch, makes sense to me (I tunnel visioned too much on the llvm tag and forgot about nixpkgs's conventions).
