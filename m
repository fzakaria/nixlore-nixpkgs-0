From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fickling: 0.1.3 -> 0.1.4
Date: Thu, 06 Nov 2025 20:22:08 +0000
Message-ID: <457948.rc2500711752@nixpkgs.nixlore.dev>
In-Reply-To: <457948.patch.eabba2c232f2@nixpkgs.nixlore.dev>
References: <457948@nixpkgs.nixlore.dev> <457948.patch.eabba2c232f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457948#discussion_r2500711752
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fickling/default.nix b/pkgs/development/python-modules/fickling/default.nix
> @@ -34,6 +32,7 @@ buildPythonPackage rec {
>  
>    optional-dependencies = {
>      torch = [
> +      numpy

This change should be in the other commit ;)
