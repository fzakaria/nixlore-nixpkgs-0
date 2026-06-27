From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.numpy: fix build
Date: Sat, 27 Jun 2026 14:22:02 +0000
Message-ID: <536047.rc3486183354@nixpkgs.nixlore.dev>
In-Reply-To: <536047.rc3486179945@nixpkgs.nixlore.dev>
References: <536047@nixpkgs.nixlore.dev> <536047.rc3486179945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536047#discussion_r3486183354
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -48,13 +48,6 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-RiC1dLoDamK5B2VzHBL0V//K/Vix25q11wNGcl3Witk=";
>    };
>  
> -  patches = lib.optionals python.hasDistutilsCxxPatch [
> -    # We patch cpython/distutils to fix https://bugs.python.org/issue1222585
> -    # Patching of numpy.distutils is needed to prevent it from undoing the
> -    # patch to distutils.
> -    ./numpy-distutils-C++.patch

That would be smart. Deleted
