From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwm: 6.6 -> 6.8
Date: Sat, 01 Aug 2026 15:27:11 +0000
Message-ID: <548021.rc3695912983@nixpkgs.nixlore.dev>
In-Reply-To: <548021.patch.a4d7d24ec56f@nixpkgs.nixlore.dev>
References: <548021@nixpkgs.nixlore.dev> <548021.patch.a4d7d24ec56f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548021#discussion_r3695912983
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwm/package.nix b/pkgs/by-name/dw/dwm/package.nix
> @@ -72,7 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
>        tags.
>      '';
>      license = lib.licenses.mit;
> -    platforms = lib.platforms.all;
>      mainProgram = "dwm";
> +    platforms = lib.platforms.all;

Can you please move `platforms` back, so diff is not bigger than necessary?
