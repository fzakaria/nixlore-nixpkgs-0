From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:27:16 +0000
Message-ID: <591060.rc4792424487@nixpkgs.nixlore.dev>
In-Reply-To: <591060.rc4786450475@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.rc4786450475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792424487
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix
> @@ -0,0 +1,81 @@
> [...]
> +  tree,
> +  stage3,
> +}:
> +
> +let
> +  files = "${ghc-bootstrap-src}/ghc622";
> +  nonPie = {
> +    NIX_CFLAGS_COMPILE = "-fno-pie";

Okay, makes sense. It doesn't look like a comment was added though.
