From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-artwork.wallpapers.*: set pname and version
Date: Fri, 30 Jan 2026 01:53:21 +0000
Message-ID: <482982.rc2744282276@nixpkgs.nixlore.dev>
In-Reply-To: <482982.patch.861cc1803338@nixpkgs.nixlore.dev>
References: <482982@nixpkgs.nixlore.dev> <482982.patch.861cc1803338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482982#discussion_r2744282276
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
> @@ -7,15 +7,22 @@
> [...]
>  
>      let
>        pkg = stdenv.mkDerivation {
> -        inherit name src;
> +        inherit
> +          pname
> +          version
> +          name

why set name explicitly? shouldn't it be automatically derived from pname and version?
