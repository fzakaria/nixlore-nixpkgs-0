From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskellPackages: clean up overrides for failing / broken packages
Date: Tue, 21 Apr 2026 08:08:47 +0000
Message-ID: <511554.rc3115968238@nixpkgs.nixlore.dev>
In-Reply-To: <511554.patch.c328b2a02fa9@nixpkgs.nixlore.dev>
References: <511554@nixpkgs.nixlore.dev> <511554.patch.c328b2a02fa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511554#discussion_r3115968238
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2897,12 +2445,6 @@ with haskellLib;
>    # https://github.com/phadej/aeson-extra/issues/62
>    aeson-extra = doJailbreak super.aeson-extra;
> 
> -  # composite-aeson <0.8, composite-base <0.8
> -  compdoc = doJailbreak super.compdoc;
> -
> -  # composite-aeson <0.8, composite-base <0.8
> -  haskell-coffee = doJailbreak super.haskell-coffee;

This seems to be removed in error, it builds fine on haskell-updates right now, but breaks without the jailbreak.
