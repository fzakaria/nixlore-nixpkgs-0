From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 15:40:21 +0000
Message-ID: <445672.rc2426700723@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2373753816@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2373753816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2426700723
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

cabal doesn't need it but cabal2nix says we do
