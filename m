From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Wed, 24 Sep 2025 01:19:40 +0000
Message-ID: <445672.rc2373814742@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2373753816@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2373753816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2373814742
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -82,6 +82,9 @@ in
>    haddock-library =
>      assert super.haddock-library.version == "1.11.0";
>      doJailbreak super.haddock-library;
> +
> +  libiserv = doJailbreak super.libiserv;

Oh, cabal2nix hid this bit of information
https://github.com/stable-haskell/iserv-proxy/blob/150605195cb7183a6fb7bed82f23fedf37c6f52a/iserv-proxy.cabal#L90-L92
