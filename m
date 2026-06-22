From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-lxml: 2026.01.01 -> 2026.02.16, add dependency
Date: Mon, 22 Jun 2026 11:02:52 +0000
Message-ID: <507572.rc3451698405@nixpkgs.nixlore.dev>
In-Reply-To: <507572.rc3445079377@nixpkgs.nixlore.dev>
References: <507572@nixpkgs.nixlore.dev> <507572.rc3445079377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507572#discussion_r3451698405
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-revealtype-injector/default.nix b/pkgs/development/python-modules/pytest-revealtype-injector/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "pytest-revealtype-injector";
> +  version = "0.9.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

I don't know why I didn't do that in the first place. Thanks, fixed.
