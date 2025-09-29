From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Mon, 29 Sep 2025 07:37:20 +0000
Message-ID: <439982.rc2386987953@nixpkgs.nixlore.dev>
In-Reply-To: <439982.rc2384162608@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.rc2384162608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2386987953
X-GitHub-Login: alyssais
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

Right you are.
