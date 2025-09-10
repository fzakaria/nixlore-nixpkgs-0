From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Wed, 10 Sep 2025 10:03:24 +0000
Message-ID: <439982.rc2336244684@nixpkgs.nixlore.dev>
In-Reply-To: <439982.patch.c47baecb06d6@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.patch.c47baecb06d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2336244684
X-GitHub-Login: alyssais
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

This looks like it shouldn't be in the buddy commit?
