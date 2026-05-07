From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcmojave-cursors: init at 0-unstable-2026-05-05
Date: Thu, 07 May 2026 03:27:13 +0000
Message-ID: <516977.rc3198782907@nixpkgs.nixlore.dev>
In-Reply-To: <516977.patch.2fd13d46e192@nixpkgs.nixlore.dev>
References: <516977@nixpkgs.nixlore.dev> <516977.patch.2fd13d46e192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516977#discussion_r3198782907
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcmojave-cursors/package.nix b/pkgs/by-name/mc/mcmojave-cursors/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  stdenvNoCC,
> +  lib,
> +  fetchFromGitHub,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "mcmojave-cursors";
> +  version = "0-unstable-2026-05-05";

when you do unstable versions, the date should be from when the commit is from, not when the package is added (https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning)
