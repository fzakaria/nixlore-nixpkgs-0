From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Thu, 05 Feb 2026 23:07:44 +0000
Message-ID: <487341.rc2771532665@nixpkgs.nixlore.dev>
In-Reply-To: <487341.patch.5ee8361fb645@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev> <487341.patch.5ee8361fb645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#discussion_r2771532665
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
> @@ -28,17 +28,26 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "angr";
> -  version = "9.2.193";
> +  version = "9.2.197";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";

Dito
