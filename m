From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokemon-colorscripts: init at 0-unstable-2024-10-19
Date: Tue, 05 Aug 2025 05:48:24 +0000
Message-ID: <431000.rc2253186597@nixpkgs.nixlore.dev>
In-Reply-To: <431000.patch.2c8adb01de47@nixpkgs.nixlore.dev>
References: <431000@nixpkgs.nixlore.dev> <431000.patch.2c8adb01de47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431000#discussion_r2253186597
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  stdenv,
> +  fetchFromGitLab,
> +  lib,
> +  ...

```suggestion

```
ellipses don't belong in package recipes, callPackage can deal with an arbitrary number of args
