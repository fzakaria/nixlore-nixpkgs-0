From: "colinxu2020" <colinxu2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: fix licenses
Date: Sat, 14 Nov 2026 02:43:08 +0000
Message-ID: <587622.rc4571017707@nixpkgs.nixlore.dev>
In-Reply-To: <587622.rc4566164512@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev> <587622.rc4566164512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622#discussion_r4571017707
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sblim-sfcc/package.nix b/pkgs/by-name/sb/sblim-sfcc/package.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation {
>    meta = {
>      description = "Small Footprint CIM Client Library";
>      homepage = "https://sourceforge.net/projects/sblim/";
> -    license = lib.licenses.cpl10;
> +    license = lib.licenses.epl10;

https://github.com/kkaempf/sblim-sfcc/commit/ab23a4453ebe431a6dd912e43796275ae7baa97d

Looks like he means EPL 1.0 Only
