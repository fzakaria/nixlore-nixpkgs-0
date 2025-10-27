From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 27 Oct 2025 21:35:50 +0000
Message-ID: <445672.rc2467144950@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2462011150@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2462011150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2467144950
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
> @@ -60,6 +59,11 @@ in
>    xhtml = null;
>    Win32 = null;
>  
> +  # Was only ever released for a few exact versions of ghc

The whole situation is also confusing to me really: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2430214570
