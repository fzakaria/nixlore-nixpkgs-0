From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycups: modernize and migrate to pyproject
Date: Mon, 15 Jun 2026 00:32:06 +0000
Message-ID: <523013.rc3410519208@nixpkgs.nixlore.dev>
In-Reply-To: <523013.patch.ecd6e3e99aac@nixpkgs.nixlore.dev>
References: <523013@nixpkgs.nixlore.dev> <523013.patch.ecd6e3e99aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523013#discussion_r3410519208
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycups/default.nix b/pkgs/development/python-modules/pycups/default.nix
> @@ -5,18 +5,21 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "pycups";
>    version = "2.0.4";
> -  format = "setuptools";
> +  pyproject = true;

`__strucutredAttrs = true;` while we're at it?
