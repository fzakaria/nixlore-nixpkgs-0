From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 27 Oct 2025 20:57:05 +0000
Message-ID: <445672.rc2467065046@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2462015080@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2462015080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2467065046
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/iserv-proxy/default.nix b/pkgs/development/tools/haskell/iserv-proxy/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    binary
> +    bytestring
> +    directory
> +    filepath
> +    ghci
> +    network
> +  ];
> +  description = "iserv allows GHC to delegate Template Haskell computations";

Seems inherited from
https://gitlab.haskell.org/ghc/ghc/-/blob/99d5707f0cb4fcc5901788f86d7065089203a505/utils/iserv/iserv.cabal.in#L12
