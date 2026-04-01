From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Wed, 01 Apr 2026 10:52:28 +0000
Message-ID: <452306.rc3021313603@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc3021275195@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc3021275195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r3021313603
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
> @@ -39,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = [
>      ./gnu-install-dirs.patch
> +    ./mlir-tablegen-imported-target.patch

Added
