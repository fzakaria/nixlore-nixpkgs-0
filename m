From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spinners: migrate to pyproject
Date: Wed, 05 Aug 2026 10:26:56 +0000
Message-ID: <549190.rc3719816236@nixpkgs.nixlore.dev>
In-Reply-To: <549190.rc3715569578@nixpkgs.nixlore.dev>
References: <549190@nixpkgs.nixlore.dev> <549190.rc3715569578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549190#discussion_r3719816236
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spinners/default.nix b/pkgs/development/python-modules/spinners/default.nix
> @@ -2,18 +2,24 @@
> [...]
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "spinners";
>    version = "0.0.24";
> -  format = "setuptools";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;

- https://github.com/NixOS/nixpkgs/issues/205690
