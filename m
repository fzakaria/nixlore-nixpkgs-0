From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3.pkgs.zarr: 3.1.1 -> 3.1.5
Date: Sun, 15 Mar 2026 18:42:42 +0000
Message-ID: <492477.rc2937148715@nixpkgs.nixlore.dev>
In-Reply-To: <492477.patch.83dc40f93b68@nixpkgs.nixlore.dev>
References: <492477@nixpkgs.nixlore.dev> <492477.patch.83dc40f93b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492477#discussion_r2937148715
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
> @@ -40,35 +76,100 @@ buildPythonPackage rec {
> [...]
> +      gpu = [
> +        cupy
> +      ];
> +      cli = [
> +        typer
> +      ];
> +      # Development extras
> +      test = [

This is nonsense. Removing in https://github.com/NixOS/nixpkgs/pull/500175.
