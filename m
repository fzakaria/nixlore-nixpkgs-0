From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Tue, 29 Jul 2025 12:39:52 +0000
Message-ID: <428306.rc2239693440@nixpkgs.nixlore.dev>
In-Reply-To: <428306.rc2239575211@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.rc2239575211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2239693440
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -478,6 +478,9 @@ let
>      // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "16") {
>        mlir = callPackage ./mlir { };
>        libclc = callPackage ./libclc { };
> +      flang = callPackage ./flang {
> +        mlir = tools.mlir;
> +      };

moved
