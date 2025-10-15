From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Wed, 15 Oct 2025 19:58:58 +0000
Message-ID: <450602.rc2433777977@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2433099430@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2433099430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2433777977
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -18,11 +17,9 @@
> [...]
>  }:
> -let
> +
> +buildPythonPackage rec {
>    version = "0.22.1";
> -in
> -buildPythonPackage {
> -  inherit version;

OK since it is your package, and you insist I won't mind minimizing the diff.
