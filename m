From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 19:22:58 +0000
Message-ID: <440273.rc2328812235@nixpkgs.nixlore.dev>
In-Reply-To: <440273.patch.831ef807cf7f@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.patch.831ef807cf7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328812235
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
> @@ -73,8 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals withLLVM [
>      # Slang only supports LLVM 14:
>      # https://github.com/shader-slang/slang/blob/v2025.15/docs/building.md#llvm-support
> -    llvmPackages_14.llvm
> -    llvmPackages_14.libclang
> +    llvmPackages.llvm
> +    llvmPackages.libclang

Maybe move the comment to `meta.broken`, makes more sense there, I'd say.
