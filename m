From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Mon, 29 Sep 2025 07:44:58 +0000
Message-ID: <439982.rc2387006106@nixpkgs.nixlore.dev>
In-Reply-To: <439982.patch.d1fd12866891@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.patch.d1fd12866891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2387006106
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttf2pt1/package.nix b/pkgs/by-name/tt/ttf2pt1/package.nix
> @@ -47,7 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "True Type to Postscript Type 3 converter, fpdf";
>      homepage = "https://ttf2pt1.sourceforge.net/index.html";
> -    license = "ttf2pt1";
> +    license = {
> +      fullName = "ttf2pt1 License";
> +      url = "https://git.altlinux.org/gears/t/ttf2pt1.git?p=ttf2pt1.git;a=blob;f=ttf2pt1/COPYRIGHT;h=75e8f38e5a7638ee7d23892c86442ddcc35f4761;hb=f3cdb9f16159edf8115dc81520be9af791e846b2";
> +    };

Fedora calls this GPL-2.0-or-later AND LicenseRef-Callaway-BSD-with-advertising. Is that right? It does look like standard stuff to me.
