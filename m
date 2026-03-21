From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.qtile{,-extras}: 0.34.1 -> 0.35.0
Date: Sat, 21 Mar 2026 22:38:46 +0000
Message-ID: <501995.rc2970436511@nixpkgs.nixlore.dev>
In-Reply-To: <501995.patch.6d3f2f36a187@nixpkgs.nixlore.dev>
References: <501995@nixpkgs.nixlore.dev> <501995.patch.6d3f2f36a187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501995#discussion_r2970436511
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -22,29 +22,20 @@
> [...]
>    nixosTests,
>  }:
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "qtile-extras";
> -  version = "0.34.1";
> +  version = "0.35.0";
>    # nixpkgs-update: no auto update

~~Maybe we should enable auto updates now? Not sure why we disabled them earlier...~~ OH I didn't meant to comment this, will mark it as resolved!
