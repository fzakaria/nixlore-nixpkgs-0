From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gensim: fix build with python 3.14
Date: Tue, 14 Jul 2026 15:51:13 +0000
Message-ID: <541782.rc3580531859@nixpkgs.nixlore.dev>
In-Reply-To: <541782.patch.e768cd917417@nixpkgs.nixlore.dev>
References: <541782@nixpkgs.nixlore.dev> <541782.patch.e768cd917417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541782#discussion_r3580531859
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemd/default.nix b/pkgs/development/python-modules/pyemd/default.nix
> @@ -1,52 +1,43 @@
> [...]
>    setuptools,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pyemd";
> -  version = "1.0.0";
> +  version = "2.0.0";
>    pyproject = true;

add `__structuredAttrs = true;`
