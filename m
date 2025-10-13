From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Mon, 13 Oct 2025 17:51:21 +0000
Message-ID: <442387.rc2426977443@nixpkgs.nixlore.dev>
In-Reply-To: <442387.r3332539835@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev> <442387.r3332539835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#discussion_r2426977443
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -89,7 +89,7 @@ let
>    toTxt =
>      v:
>      if lib.isBool v then
> -      if v then "YES" else "NO"
> +      lib.toUpper (lib.boolToYesNo v)

same
