From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bakoma_ttf: use installFonts
Date: Thu, 10 Sep 2026 21:48:58 +0000
Message-ID: <561358.rc3983801354@nixpkgs.nixlore.dev>
In-Reply-To: <561358.rc3983688225@nixpkgs.nixlore.dev>
References: <561358@nixpkgs.nixlore.dev> <561358.rc3983688225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561358#discussion_r3983801354
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bakoma_ttf/package.nix b/pkgs/by-name/ba/bakoma_ttf/package.nix
> @@ -1,23 +1,19 @@
> [...]
> +stdenvNoCC.mkDerivation {
>    pname = "bakoma-ttf";
>    version = "2.2";
>  
>    src = fetchurl {
> -    name = "${pname}.tar.bz2";
> -    url = "http://tarballs.nixos.org/sha256/1j1y3cq6ys30m734axc0brdm2q9n2as4h32jws15r7w5fwr991km";
> +    url = "http://tarballs.nixos.org/sha256/1j1y3cq6ys30m734axc0brdm2q9n2as4h32jws15r7w5fwr991km/bakoma-ttf.tar.bz2";

Indeed, fetchurl needed the `name` to fetch the file properly, first time messing with tarballs.nixos.org. Should be fixed now, thank you!
