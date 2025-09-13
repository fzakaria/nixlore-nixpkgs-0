From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Sat, 13 Sep 2025 17:43:38 +0000
Message-ID: <439982.rc2346865674@nixpkgs.nixlore.dev>
In-Reply-To: <439982.rc2336244684@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.rc2336244684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2346865674
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boolstuff/package.nix b/pkgs/by-name/bo/boolstuff/package.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "Library for operations on boolean expression binary trees";
>      homepage = "http://perso.b2b2c.ca/~sarrazip/dev/boolstuff.html";
> -    license = "GPL";
> +    license = lib.licenses.gpl2Only;

Ah yeah, my mistake.
