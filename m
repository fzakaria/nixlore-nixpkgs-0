From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catppuccin-qt5ct: 2023-03-21 -> 0-unstable-2025-03-29, add support for qt6ct
Date: Thu, 07 Aug 2025 14:06:10 +0000
Message-ID: <431749.rc2260448265@nixpkgs.nixlore.dev>
In-Reply-To: <431749.patch.41e3c55a6f44@nixpkgs.nixlore.dev>
References: <431749@nixpkgs.nixlore.dev> <431749.patch.41e3c55a6f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431749#discussion_r2260448265
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-qt5ct/package.nix b/pkgs/by-name/ca/catppuccin-qt5ct/package.nix
> @@ -5,27 +5,31 @@
>  }:
>  stdenvNoCC.mkDerivation {
>    pname = "catppuccin-qt5ct";
> -  version = "2023-03-21";
> +  version = "2025-03-29";

This should also be updated to `0-unstable-2025-03-29` per version conventions. It wasn't fixed before since IIRC this package predates those conventions
