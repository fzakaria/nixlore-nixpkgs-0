From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: remove usage of `with`
Date: Tue, 28 Jul 2026 21:08:01 +0000
Message-ID: <546793.rc3669196268@nixpkgs.nixlore.dev>
In-Reply-To: <546793.rc3669135841@nixpkgs.nixlore.dev>
References: <546793@nixpkgs.nixlore.dev> <546793.rc3669135841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546793#discussion_r3669196268
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -2,19 +2,20 @@
> [...]
>    inherit (pkgs) lib;
>  
> -  warnAfterVersion =
> -    ver: pkg:
> -    lib.warnIf (lib.versionOlder ver
> -      super.${pkg.pname}.version
> -    ) "override for haskell.packages.ghc910.${pkg.pname} may no longer be needed" pkg;
> -

That removal was totally unintentional. Will fix.
