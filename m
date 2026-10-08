From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osm2pgsql,tilemaker: use lua5_5
Date: Thu, 08 Oct 2026 13:44:30 +0000
Message-ID: <571454.rc4219709959@nixpkgs.nixlore.dev>
In-Reply-To: <571454.rc4219620390@nixpkgs.nixlore.dev>
References: <571454@nixpkgs.nixlore.dev> <571454.rc4219620390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571454#discussion_r4219709959
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osm2pgsql/package.nix b/pkgs/by-name/os/osm2pgsql/package.nix
> @@ -26,6 +26,7 @@
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "osm2pgsql";
>    version = "2.3.1";
> +  # XXX: Check the Lua version on update

Idk, just something I use personally to grab my attention. I think some Vim syntax files highlight comments that start with `TODO`, `FIXME`, and `XXX` and those other ones don't really apply.
