From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mtools: fix license, remove outdated patch, adopt
Date: Sat, 31 Oct 2026 21:21:53 +0000
Message-ID: <567661.rc4433344013@nixpkgs.nixlore.dev>
In-Reply-To: <567661.rc4160387886@nixpkgs.nixlore.dev>
References: <567661@nixpkgs.nixlore.dev> <567661.rc4160387886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567661#discussion_r4433344013
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtools/package.nix b/pkgs/by-name/mt/mtools/package.nix
> @@ -39,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://www.gnu.org/software/mtools/";
>      description = "Utilities to access MS-DOS disks";
>      platforms = lib.platforms.unix;
> -    license = lib.licenses.gpl3;
> +    license = lib.licenses.gpl3Only;

true, thanks
also GNU Free Documentation License v1.3 or later for the manpage
