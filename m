From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Sat, 13 Sep 2025 18:28:22 +0000
Message-ID: <439982.rc2346887366@nixpkgs.nixlore.dev>
In-Reply-To: <439982.rc2336734199@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.rc2336734199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2346887366
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buddy/package.nix b/pkgs/by-name/bu/buddy/package.nix
> @@ -27,7 +27,10 @@ stdenv.mkDerivation rec {
>    meta = {
>      homepage = "https://sourceforge.net/projects/buddy/";
>      description = "Binary decision diagram package";
> -    license = "as-is";
> +    license = {
> +      url = "https://sourceforge.net/p/buddy/gitcode/ci/master/tree/README";

All I found with that are similar licenses like some MIT variants, but not this one.
