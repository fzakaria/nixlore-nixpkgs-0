From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Wed, 19 Aug 2026 06:59:35 +0000
Message-ID: <549823.rc3810750032@nixpkgs.nixlore.dev>
In-Reply-To: <549823.patch.3231d1ea41e9@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev> <549823.patch.3231d1ea41e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#discussion_r3810750032
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -263,7 +296,11 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Glasgow Haskell Compiler";
>      license = lib.licenses.bsd3;
>      platforms = builtins.attrNames ghcDebs;
> -    maintainers = [ lib.maintainers.OPNA2608 ];
> +    maintainers = [
> +      lib.maintainers.OPNA2608

```suggestion
      # powerpc64-linux
      lib.maintainers.OPNA2608
```
