From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: more pkgsCross.ucrt64 fixes
Date: Mon, 13 Oct 2025 14:43:12 +0000
Message-ID: <449004.rc2426558812@nixpkgs.nixlore.dev>
In-Reply-To: <449004@nixpkgs.nixlore.dev>
References: <449004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449004#discussion_r2426558812
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
> @@ -55,6 +55,7 @@ self: super: {
>    # GHC only bundles the xhtml library if haddock is enabled, check if this is
>    # still the case when updating: https://gitlab.haskell.org/ghc/ghc/-/blob/0198841877f6f04269d6050892b98b5c3807ce4c/ghc.mk#L463
>    xhtml = if self.ghc.hasHaddock or true then null else doDistribute self.xhtml_3000_4_0_0;
> +  Win32 = null;

I don't see this added for 9.0 and 9.4 - is this on purpose?
