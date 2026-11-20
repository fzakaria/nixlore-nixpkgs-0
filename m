From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ament-cmake: init at 2.9.0, python3Packages.ament-index-python: init at 1.14.0, ament-lint: init at 0.21.0
Date: Fri, 20 Nov 2026 16:49:10 +0000
Message-ID: <517456.rc4645177462@nixpkgs.nixlore.dev>
In-Reply-To: <517456.patch.50bba9b52740@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev> <517456.patch.50bba9b52740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456#discussion_r4645177462
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ament-clang-format/default.nix b/pkgs/development/python-modules/ament-clang-format/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ pyyaml ];
> +
> +  pythonImportsCheck = [ "ament_clang_format" ];
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;

I *think* these are on for python packages by default but I could be wrong. If they're on by default, you can save yourself the trouble of setting them manually in each of the packages.
