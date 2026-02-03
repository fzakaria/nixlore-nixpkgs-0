From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.klayout: 0.30.4.post1 -> 0.30.5
Date: Tue, 03 Feb 2026 15:37:51 +0000
Message-ID: <482632.rc2759695339@nixpkgs.nixlore.dev>
In-Reply-To: <482632.patch.ecbac368e4ba@nixpkgs.nixlore.dev>
References: <482632@nixpkgs.nixlore.dev> <482632.patch.ecbac368e4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482632#discussion_r2759695339
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/klayout/default.nix b/pkgs/development/python-modules/klayout/default.nix
> @@ -1,50 +1,59 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-WigRictn6CxOPId2YitlEm43vEw+dSRWdoareD9HtMc=";
>    };
>  
> -  build-system = [
> -    cython
> +  nativeBuildInputs = [
>      setuptools

`setuptools` is a python package. It should go in `build-system`.
