From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:35:43 +0000
Message-ID: <591060.rc4792512659@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792512659
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
> @@ -0,0 +1,213 @@
> [...]
> +  # ghc/utils/unlit, which the driver runs on .lhs sources
> +  unlit = stdenv.mkDerivation {
> +    pname = "ghc-6.2.2-unlit";
> +    version = "6.2.2";
> +
> +    dontUnpack = true;
> +
> +    strictDeps = true;

Sorry, I forgot to mention it since it was less relevant here, but let's make sure `__structuredAttrs` is set too
