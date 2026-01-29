From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages: fix some pkgsCross.ucrt64 packages
Date: Thu, 29 Jan 2026 00:07:19 +0000
Message-ID: <481185.rc2739148259@nixpkgs.nixlore.dev>
In-Reply-To: <481185.rc2736059503@nixpkgs.nixlore.dev>
References: <481185@nixpkgs.nixlore.dev> <481185.rc2736059503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481185#discussion_r2739148259
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -509,15 +509,19 @@ with haskellLib;
> [...]
>        name = "basement-i686-ghc-9.4.patch";
>        url = "https://github.com/haskell-foundation/foundation/pull/573/commits/38be2c93acb6f459d24ed6c626981c35ccf44095.patch";
>        sha256 = "17kz8glfim29vyhj8idw8bdh3id5sl9zaq18zzih3schfvyjppj7";
>        stripLen = 1;
>      })
> +
> +    # Fixes compilation on windows
> +    ./patches/basement-add-cast.patch

Repo is archived, package is abandoned: https://github.com/haskell-foundation/foundation
