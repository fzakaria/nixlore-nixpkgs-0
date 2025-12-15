From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 20:45:57 +0000
Message-ID: <470777.rc2620796261@nixpkgs.nixlore.dev>
In-Reply-To: <470777.patch.53d3c3925578@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.patch.53d3c3925578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2620796261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colanderalchemy/default.nix b/pkgs/development/python-modules/colanderalchemy/default.nix
> @@ -7,7 +7,7 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "colanderclchemy";
> +  pname = "ColanderAlchemy";

This is not a good fix as it breaks the normalistation we do. The correct way would be to change pname in fetchPypi to the uppercase string.
