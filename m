From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.qtile{,-extras}: 0.34.1 -> 0.35.0
Date: Sat, 21 Mar 2026 22:39:18 +0000
Message-ID: <501995.rc2970437621@nixpkgs.nixlore.dev>
In-Reply-To: <501995.patch.6d3f2f36a187@nixpkgs.nixlore.dev>
References: <501995@nixpkgs.nixlore.dev> <501995.patch.6d3f2f36a187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501995#discussion_r2970437621
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -22,29 +22,20 @@
>    xorg-server,
>    nixosTests,
>  }:
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {

Nit: I personally prefer putting the `finalAttrs` pattern changes in a different commit.
