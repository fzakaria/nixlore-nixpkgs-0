From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: 3.11.9 -> 3.13.0
Date: Wed, 07 Oct 2026 17:04:11 +0000
Message-ID: <568793.rc4209668262@nixpkgs.nixlore.dev>
In-Reply-To: <568793.patch.e166086acc73@nixpkgs.nixlore.dev>
References: <568793@nixpkgs.nixlore.dev> <568793.patch.e166086acc73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568793#discussion_r4209668262
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
> @@ -29,14 +29,14 @@
>  
>  buildPythonPackage rec {
>    pname = "orjson";
> -  version = "3.11.9";
> +  version = "3.12.0";
>    pyproject = true;

Could set `__structuredAttrs` while there.
