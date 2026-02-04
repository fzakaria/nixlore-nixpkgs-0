From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gios: 6.1.2 -> 7.0.0
Date: Wed, 04 Feb 2026 20:23:13 +0000
Message-ID: <476465.rc2765838521@nixpkgs.nixlore.dev>
In-Reply-To: <476465.patch.5041445769b6@nixpkgs.nixlore.dev>
References: <476465@nixpkgs.nixlore.dev> <476465.patch.5041445769b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476465#discussion_r2765838521
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gios/default.nix b/pkgs/development/python-modules/gios/default.nix
> @@ -15,16 +15,16 @@
> [...]
>  buildPythonPackage rec {
>    pname = "gios";
> -  version = "6.1.2";
> +  version = "7.0.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.12";
> +  disabled = pythonOlder "3.14";

Why was this merged? It breaks the Home Assistant integration.
