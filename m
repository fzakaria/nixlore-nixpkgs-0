From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: run more of them in ci and hydra
Date: Fri, 08 Aug 2025 11:55:15 +0000
Message-ID: <428706.rc2262754490@nixpkgs.nixlore.dev>
In-Reply-To: <428706.patch.4a79d7eb6db0@nixpkgs.nixlore.dev>
References: <428706@nixpkgs.nixlore.dev> <428706.patch.4a79d7eb6db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428706#discussion_r2262754490
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
> @@ -176,43 +176,43 @@ let
> [...]
> +    {
> +      inherit mbuffer;
> +      # gnu64-bash = pkgs.pkgsCross.gnu64.bash; # https://github.com/NixOS/nixpkgs/issues/243164
> +      gcc_multi-cc = pkgs.gcc_multi.cc;
> +      musl-stdenv = pkgs.pkgsMusl.stdenv;
> +      llvm-stdenv = pkgs.pkgsLLVM.stdenv;
> +      static-bash = pkgs.pkgsStatic.bash;
> +      # gnu64-simplekernel-bash = pkgs.pkgsCross.gnu64_simplekernel.bash;   # https://github.com/NixOS/nixpkgs/issues/264989

```suggestion
      # gnu64_simplekernel-bash = pkgs.pkgsCross.gnu64_simplekernel.bash;   # https://github.com/NixOS/nixpkgs/issues/264989
```
