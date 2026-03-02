From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: remove cygwin from platforms
Date: Mon, 02 Mar 2026 13:40:14 +0000
Message-ID: <495348.rc2872519464@nixpkgs.nixlore.dev>
In-Reply-To: <495348.rc2869704161@nixpkgs.nixlore.dev>
References: <495348@nixpkgs.nixlore.dev> <495348.rc2869704161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495348#discussion_r2872519464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -124,7 +124,7 @@ let
>        description = "Tcl scripting language";
>        homepage = "https://www.tcl.tk/";
>        license = lib.licenses.tcltk;
> -      platforms = lib.platforms.all;
> +      platforms = lib.subtractLists lib.platforms.cygwin lib.platforms.all;

or badPlatforms?
