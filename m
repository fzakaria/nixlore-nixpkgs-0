From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bidsschematools: 1.1.1 -> 1.1.2
Date: Mon, 03 Nov 2025 20:39:47 +0000
Message-ID: <458222.rc2487791200@nixpkgs.nixlore.dev>
In-Reply-To: <458222.patch.2dfb77233720@nixpkgs.nixlore.dev>
References: <458222@nixpkgs.nixlore.dev> <458222.patch.2dfb77233720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458222#discussion_r2487791200
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bidsschematools/default.nix b/pkgs/development/python-modules/bidsschematools/default.nix
> @@ -11,15 +11,13 @@
>  
>  buildPythonPackage rec {
>    pname = "bidsschematools";
> -  version = "1.1.1";
> +  version = "1.1.2";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";

Remove `pythonOlder` from arguments.
