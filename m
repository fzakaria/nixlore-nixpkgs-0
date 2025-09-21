From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:48:11 +0000
Message-ID: <442066.rc2366285014@nixpkgs.nixlore.dev>
In-Reply-To: <442066.rc2366270422@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.rc2366270422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366285014
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -365,6 +378,35 @@ rec {
>      else
>        mapAttrs mkAttrOverridable pkgs;
>  
> +  makeAlias =

Since I started in `customisation.nix`, I had `makeOverridable`next door, so... but yeah, I'm fine with `mkX`, too.
