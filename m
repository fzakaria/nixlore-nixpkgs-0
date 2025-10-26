From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.36.04 -> 6.38.00
Date: Sun, 26 Oct 2025 14:40:17 +0000
Message-ID: <454678.rc2463856841@nixpkgs.nixlore.dev>
In-Reply-To: <454678.patch.b6ace79de1bd@nixpkgs.nixlore.dev>
References: <454678@nixpkgs.nixlore.dev> <454678.patch.b6ace79de1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454678#discussion_r2463856841
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -170,7 +152,7 @@ stdenv.mkDerivation rec {
>      "-Dfitsio=OFF"
>      "-Dmathmore=ON"
>      "-Dsqlite=OFF"
> -    "-Dtmva-pymva=OFF"
> +    "-Dthisroot_scripts=OFF"

This will break the setup hook and other users?
