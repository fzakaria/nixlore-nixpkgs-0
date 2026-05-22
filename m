From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-magic: modernize and migrate to pyproject
Date: Fri, 22 May 2026 15:06:54 +0000
Message-ID: <523014.rc3289312367@nixpkgs.nixlore.dev>
In-Reply-To: <523014.patch.2eefe047d240@nixpkgs.nixlore.dev>
References: <523014@nixpkgs.nixlore.dev> <523014.patch.2eefe047d240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523014#discussion_r3289312367
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-magic/default.nix b/pkgs/development/python-modules/python-magic/default.nix
> @@ -7,17 +7,18 @@
> [...]
> +  setuptools,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "python-magic";
>    version = "0.4.27";
>    format = "setuptools";

It should be `pyproject = true;` instead of specifying format.
