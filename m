From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydivsufsort: init at 0.0.20
Date: Mon, 02 Feb 2026 19:04:54 +0000
Message-ID: <482895.rc2755815085@nixpkgs.nixlore.dev>
In-Reply-To: <482895.patch.ab6e76f3944a@nixpkgs.nixlore.dev>
References: <482895@nixpkgs.nixlore.dev> <482895.patch.ab6e76f3944a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482895#discussion_r2755815085
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydivsufsort/default.nix b/pkgs/development/python-modules/pydivsufsort/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  fetchPypi,
> +  lib,
> +  numpy,
> +  setuptools,
> +  cmake,
> +}:
> +
> +buildPythonPackage (finalAttrs: {

Thank you for including `finalAttrs`
