From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mtools: fix license, remove outdated patch, adopt
Date: Thu, 01 Oct 2026 20:55:03 +0000
Message-ID: <567661.rc4160387886@nixpkgs.nixlore.dev>
In-Reply-To: <567661.patch.a2b1f7416de8@nixpkgs.nixlore.dev>
References: <567661@nixpkgs.nixlore.dev> <567661.patch.a2b1f7416de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567661#discussion_r4160387886
X-GitHub-Login: thunze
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

Looking at the file headers, shouldn't `meta.license` be `gpl3Plus`?
