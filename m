From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6Packages.pyotherside: init at 1.6.2
Date: Mon, 13 Apr 2026 13:45:09 +0000
Message-ID: <504125.rc3073397466@nixpkgs.nixlore.dev>
In-Reply-To: <504125.rc3066374826@nixpkgs.nixlore.dev>
References: <504125@nixpkgs.nixlore.dev> <504125.rc3066374826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504125#discussion_r3073397466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pyotherside/default.nix b/pkgs/development/libraries/pyotherside/default.nix
> @@ -5,11 +5,15 @@
> [...]
>    qtsvg,
>    ncurses,
>  }:
>  
> +let
> +  withQt6 = lib.strings.versionAtLeast qtbase.version "6";
> +in
>  stdenv.mkDerivation rec {

We can do that in another PR
