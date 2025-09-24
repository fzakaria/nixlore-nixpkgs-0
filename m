From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Wed, 24 Sep 2025 00:44:28 +0000
Message-ID: <445672.rc2373772883@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2373772883
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/iserv-proxy/default.nix b/pkgs/development/tools/haskell/iserv-proxy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  libiserv,
> +  network,
> +}:
> +mkDerivation {
> +  pname = "iserv-proxy";
> +  version = "9.3";
> +
> +  # https://github.com/stable-haskell/iserv-proxy/pull/1

The official looking one is still on 9.3?
https://gitlab.haskell.org/ghc/iserv-proxy/-/blob/123190b28ec4b4c7c0b0a7e5ecd1d083f0b57830/iserv-proxy.cabal#L83-L84
