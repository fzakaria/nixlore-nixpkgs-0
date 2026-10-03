From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: turn lua, lua5, luaPackages into aliases
Date: Sat, 03 Oct 2026 14:36:29 +0000
Message-ID: <569839.rc4173561337@nixpkgs.nixlore.dev>
In-Reply-To: <569839.rc4173550799@nixpkgs.nixlore.dev>
References: <569839@nixpkgs.nixlore.dev> <569839.rc4173550799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569839#discussion_r4173561337
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -247,6 +247,10 @@ mapAliases {
>    clang18Stdenv = lib.lowPrio llvmPackages_18.stdenv;
>    clang19Stdenv = lib.lowPrio llvmPackages_19.stdenv;
>  
> +  lua = lua5; # Added 2026-10-03 preserve, reason: convenience
> +  lua5 = lua5_2_compat; # Added 2026-10-03 preserve, reason: convenience
> +  luaPackages = lua52Packages; # Added 2026-10-03 preserve, reason: convenience

I didn’t know there was an automated process. Though fuse2fs also has a date listed but I don’t think that is at risk of being removed.
