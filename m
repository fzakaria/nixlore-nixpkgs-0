From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-recursive-crawl: init at 0.2.3
Date: Sun, 31 Aug 2025 21:53:47 +0000
Message-ID: <439005.rc2312645477@nixpkgs.nixlore.dev>
In-Reply-To: <439005.rc2312637251@nixpkgs.nixlore.dev>
References: <439005@nixpkgs.nixlore.dev> <439005.rc2312637251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439005#discussion_r2312645477
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-recursive-crawl/default.nix b/pkgs/development/python-modules/colcon-recursive-crawl/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  disabledTestPaths = [
> +    # Skip the linter tests that require additional dependencies
> +    "test/test_flake8.py"
> +  ];
> +
> +  # Fix: Use underscores instead of hyphens for the Python module name

flake 8 tests doesn't work, because the linter version in nixpkgs is higher than the version, the colcon team uses
