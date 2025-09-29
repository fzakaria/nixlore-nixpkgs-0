From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Mon, 29 Sep 2025 17:23:47 +0000
Message-ID: <439982.rc2388695511@nixpkgs.nixlore.dev>
In-Reply-To: <439982.rc2387006106@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.rc2387006106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2388695511
X-GitHub-Login: jopejoe1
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

It looks like there is one Perl script in it that is licensed under GPL-2.0-or-later `$src/app/TeX/sfd2map` and [LicenseRef-Callaway](https://docs.fedoraproject.org/en-US/legal/update-existing-packages/) is just Fedora saying that they have not come around to migrating the package license to spdx.
