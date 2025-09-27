From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Sat, 27 Sep 2025 14:01:52 +0000
Message-ID: <439982.rc2384179614@nixpkgs.nixlore.dev>
In-Reply-To: <439982.rc2384162608@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.rc2384162608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2384179614
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpage/package.nix b/pkgs/by-name/mp/mpage/package.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>        ISO 8859.1 to print 8-bit characters.
>      '';
>  
> -    license = "liberal"; # a non-copyleft license, see `Copyright' file
> +    license = lib.licenses.gpl2Plus;

In the Copyright file i see a GPL2-plus header, and in the COPYING file, I see a full GPL2 license.
