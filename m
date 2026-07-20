From: "bepz" <bepz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aigpy: migrate to pyproject, use finalAttrs
Date: Mon, 20 Jul 2026 17:36:37 +0000
Message-ID: <543190.rc3616279057@nixpkgs.nixlore.dev>
In-Reply-To: <543190.rc3610460779@nixpkgs.nixlore.dev>
References: <543190@nixpkgs.nixlore.dev> <543190.rc3610460779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543190#discussion_r3616279057
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aigpy/default.nix b/pkgs/development/python-modules/aigpy/default.nix
> @@ -8,18 +8,21 @@
>    prettytable,
>    pycrypto,
>    pydub,
> +  setuptools,
>  }:
>  
>  buildPythonPackage rec {

Done :)
