From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aigpy: migrate to pyproject, use finalAttrs
Date: Sun, 19 Jul 2026 11:29:30 +0000
Message-ID: <543190.rc3610460779@nixpkgs.nixlore.dev>
In-Reply-To: <543190.patch.21e4b18a701f@nixpkgs.nixlore.dev>
References: <543190@nixpkgs.nixlore.dev> <543190.patch.21e4b18a701f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543190#discussion_r3610460779
X-GitHub-Login: Sigmanificient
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

Lets use `finalAttrs` nixpkgs pattern instead of `rec` to avoid its drawbacks!
- #315337
