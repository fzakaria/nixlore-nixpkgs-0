From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.py-key-value-aio: 0.3.0 -> 0.4.5
Date: Thu, 20 Aug 2026 17:26:39 +0000
Message-ID: <553746.rc3823841074@nixpkgs.nixlore.dev>
In-Reply-To: <553746.patch.468860e0b0de@nixpkgs.nixlore.dev>
References: <553746@nixpkgs.nixlore.dev> <553746.patch.468860e0b0de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553746#discussion_r3823841074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiofile/default.nix b/pkgs/development/python-modules/aiofile/default.nix
> @@ -5,23 +5,32 @@
> [...]
> -  setuptools,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "aiofile";
> -  version = "3.8.6";
> +  version = "3.9.0";

Why not update to 3.10.0 or better 3.12.3?
