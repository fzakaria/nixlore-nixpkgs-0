From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-installed-package-information: init at 0.2.1
Date: Wed, 03 Sep 2025 21:28:25 +0000
Message-ID: <439280.rc2320260461@nixpkgs.nixlore.dev>
In-Reply-To: <439280.patch.3a2e210a3e86@nixpkgs.nixlore.dev>
References: <439280@nixpkgs.nixlore.dev> <439280.patch.3a2e210a3e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439280#discussion_r2320260461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-installed-package-information/default.nix b/pkgs/development/python-modules/colcon-installed-package-information/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    # Skip the linter tests that require additional dependencies
> +    "test/test_flake8.py"
> +  ];
> +
> +  pythonImportsCheck = [ "colcon_installed_package_information" ];
> +
> +  pythonRemoveDeps = [
> +    # We use pytest-cov-stub instead (and it is not a runtime dependency anyways)

pytest-cov-stub is a drop in replacement but it being a runtime dependency is wrong anyhow
