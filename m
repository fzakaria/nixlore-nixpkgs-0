From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-08-20
Date: Tue, 25 Aug 2026 11:36:20 +0000
Message-ID: <554614.rc3852555159@nixpkgs.nixlore.dev>
In-Reply-To: <554614@nixpkgs.nixlore.dev>
References: <554614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554614#discussion_r3852555159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
> @@ -17,11 +17,11 @@ buildPythonPackage rec {
> [...]
>  
> -  build-system = [ setuptools ];
> +  build-system = [ setuptools_80 ];
>  
>    dependencies = [
>      distutils # for distutils.command in pbr/packaging.py
> -    setuptools # for pkg_resources
> +    setuptools_80 # for pkg_resources

This surely will not work ...
