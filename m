From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: run more of them in ci and hydra
Date: Fri, 08 Aug 2025 11:54:44 +0000
Message-ID: <428706.rc2262753360@nixpkgs.nixlore.dev>
In-Reply-To: <428706.patch.4a79d7eb6db0@nixpkgs.nixlore.dev>
References: <428706@nixpkgs.nixlore.dev> <428706.patch.4a79d7eb6db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428706#discussion_r2262753360
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
> @@ -176,43 +176,43 @@ let
> [...]
> +      static-bash = pkgs.pkgsStatic.bash;
> +      # gnu64-simplekernel-bash = pkgs.pkgsCross.gnu64_simplekernel.bash;   # https://github.com/NixOS/nixpkgs/issues/264989
> +      arm-embedded-stdenv = pkgs.pkgsCross.arm-embedded.stdenv;
> +      sheevaplug-stdenv = pkgs.pkgsCross.sheevaplug.stdenv; # for armv5tel
> +      raspberrypi-stdenv = pkgs.pkgsCross.raspberryPi.stdenv; # for armv6l
> +      armv7l-hf-multiplatform-stdenv = pkgs.pkgsCross.armv7l-hf-multiplatform.stdenv;
> +      m68k-stdenv = pkgs.pkgsCross.m68k.stdenv;
> +      aarch64-multiplatform-buid-target-gcc = pkgs.pkgsCross.aarch64-multiplatform.pkgsBuildTarget.gcc;

```suggestion
      aarch64-multiplatform-build-target-gcc = pkgs.pkgsCross.aarch64-multiplatform.pkgsBuildTarget.gcc;
```
