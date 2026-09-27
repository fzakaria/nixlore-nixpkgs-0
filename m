From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: fix homepages [1/10]
Date: Sun, 27 Sep 2026 05:32:46 +0000
Message-ID: <566989.rc4114222661@nixpkgs.nixlore.dev>
In-Reply-To: <566989.patch.6eb789e148df@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev> <566989.patch.6eb789e148df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989#discussion_r4114222661
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xteddy/package.nix b/pkgs/by-name/xt/xteddy/package.nix
> @@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      description = "Cuddly teddy bear for your X desktop";
> -    homepage = "https://weber.itn.liu.se/~stegu/xteddy/";
> +    homepage = "http://salsa.debian.org/games-team/xteddy";

this is also reachable over ssl, should be http**s**
