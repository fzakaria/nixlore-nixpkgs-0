From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] various: migrate packages to by-name
Date: Wed, 13 May 2026 02:05:00 +0000
Message-ID: <514031.rc3231023578@nixpkgs.nixlore.dev>
In-Reply-To: <514031.patch.76f1cf127f7c@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev> <514031.patch.76f1cf127f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031#discussion_r3231023578
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12117,9 +12089,7 @@ with pkgs;
>  
>    xml2rfc = with python3Packages; toPythonApplication xml2rfc;
>  
> -  ape = callPackage ../applications/misc/ape { };
> -  attemptoClex = callPackage ../applications/misc/ape/clex.nix { };
> -  apeClex = callPackage ../applications/misc/ape/apeclex.nix { };
> +  apeClex = callPackage ../by-name/ap/ape/apeclex.nix { };

This can be an entry in aliases file.

EDIT: Sorry I misunderstood this.
