From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Sat, 11 Oct 2025 21:21:57 +0000
Message-ID: <451074.rc2423136870@nixpkgs.nixlore.dev>
In-Reply-To: <451074.rc2423133500@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.rc2423133500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2423136870
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/freecad-utils.nix b/pkgs/by-name/fr/freecad/freecad-utils.nix
> @@ -3,7 +3,7 @@
>    buildEnv,
>    makeWrapper,
>    lib,
> -  python311,
> +  python,

I use `inherit (python3Packages) python` to force freecad and makeCustomizable use the same python version.
incase one override freecad's python3Packages.
