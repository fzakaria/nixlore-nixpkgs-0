From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: fix build for boost 1.89
Date: Thu, 26 Feb 2026 01:17:31 +0000
Message-ID: <493978.rc2856353602@nixpkgs.nixlore.dev>
In-Reply-To: <493978.rc2854741106@nixpkgs.nixlore.dev>
References: <493978@nixpkgs.nixlore.dev> <493978.rc2854741106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493978#discussion_r2856353602
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -104,6 +104,10 @@ freecad-utils.makeCustomizable (
>  
>        # https://github.com/FreeCAD/FreeCAD/pull/21710
>        ./0003-FreeCad-fix-font-load-crash.patch
> +
> +      # Fix build for boost 1.89 or later

OK, I've added a comment to remove for the next release as well.
