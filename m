From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opencc: 1.2.0 -> 1.4.1
Date: Thu, 23 Jul 2026 14:21:56 +0000
Message-ID: <544648.rc3638852330@nixpkgs.nixlore.dev>
In-Reply-To: <544648.patch.61ff3c44f132@nixpkgs.nixlore.dev>
References: <544648@nixpkgs.nixlore.dev> <544648.patch.61ff3c44f132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544648#discussion_r3638852330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opencc/default.nix b/pkgs/development/python-modules/opencc/default.nix
> @@ -9,13 +9,13 @@
>  
>  buildPythonPackage rec {
>    pname = "opencc";
> -  version = "1.2.0";
> +  version = "1.4.1";
>    format = "setuptools";

Can you also update to pyproject = true?
