From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 7.1.0 -> 7.1.0-unstable-2026-01-25
Date: Tue, 07 Jul 2026 23:42:54 +0000
Message-ID: <538585.rc3540316583@nixpkgs.nixlore.dev>
In-Reply-To: <538585.patch.e1a7e664b5eb@nixpkgs.nixlore.dev>
References: <538585@nixpkgs.nixlore.dev> <538585.patch.e1a7e664b5eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538585#discussion_r3540316583
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pacman/package.nix b/pkgs/by-name/pa/pacman/package.nix
> @@ -44,14 +44,14 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "pacman";
> -  version = "7.1.0";
> +  version = "7.1.0+10";

Please see the [versioning guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning); this should be `7.1.0-unstable-2026-01-25`, I think.
