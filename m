From: "colinxu2020" <colinxu2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: fix licenses
Date: Sat, 14 Nov 2026 06:45:04 +0000
Message-ID: <587622.rc4572031069@nixpkgs.nixlore.dev>
In-Reply-To: <587622.rc4566270919@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev> <587622.rc4566270919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622#discussion_r4572031069
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/icingaweb2/default.nix b/pkgs/servers/icingaweb2/default.nix
> @@ -37,7 +37,7 @@ stdenvNoCC.mkDerivation rec {
>        Analyse problems and act on them.
>      '';
>      homepage = "https://www.icinga.com/products/icinga-web-2/";
> -    license = lib.licenses.gpl2Plus;
> +    license = lib.licenses.gpl3Only;

Thanks, Resolved in ae14870
