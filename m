From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-artwork.wallpapers.*: set pname and version
Date: Fri, 30 Jan 2026 15:53:45 +0000
Message-ID: <482982.rc2746903097@nixpkgs.nixlore.dev>
In-Reply-To: <482982.rc2746874518@nixpkgs.nixlore.dev>
References: <482982@nixpkgs.nixlore.dev> <482982.rc2746874518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482982#discussion_r2746903097
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
> @@ -7,15 +7,22 @@
>  let
>    mkNixBackground =
>      {
> -      name,
> +      pname,
> +      version,
> +      name ? "${pname}-${version}",

name gets used used further down can't replace this fully without some more refactoring.
