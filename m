From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.credsweeper: 1.16.0 -> 1.17.4
Date: Wed, 12 Aug 2026 12:55:52 +0000
Message-ID: <551863.rc3766577417@nixpkgs.nixlore.dev>
In-Reply-To: <551863.rc3766564732@nixpkgs.nixlore.dev>
References: <551863@nixpkgs.nixlore.dev> <551863.rc3766564732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551863#discussion_r3766577417
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysquashfsimage/default.nix b/pkgs/development/python-modules/pysquashfsimage/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "PySquashfsImage" ];
> +
> +  # No tests

Not picked up by pytest though.
