From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Wed, 10 Sep 2025 13:17:11 +0000
Message-ID: <439982.rc2336734199@nixpkgs.nixlore.dev>
In-Reply-To: <439982.patch.851d9a470453@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.patch.851d9a470453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2336734199
X-GitHub-Login: alyssais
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

This seems to be the same as certain licenses from universities used by other projects (with the name in the license replaced), but couldn't find a common name for it. :(
