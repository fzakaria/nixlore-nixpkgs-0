From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.9.2b -> 0.10b
Date: Wed, 03 Sep 2025 21:41:10 +0000
Message-ID: <439056.rc2320292218@nixpkgs.nixlore.dev>
In-Reply-To: <439056.rc2320155068@nixpkgs.nixlore.dev>
References: <439056@nixpkgs.nixlore.dev> <439056.rc2320155068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439056#discussion_r2320292218
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/aotriton/default.nix b/pkgs/development/rocm-modules/6/aotriton/default.nix
> @@ -2,226 +2,173 @@
> [...]
> +  # Set via a preConfigure hook so a valid absolute path can be
> +  # picked if nix-shell is used against this package
> +  preConfigure = ''
> +    cmakeFlagsArray+=(
> +      "-DVENV_DIR=$(pwd)/aotriton-venv/"
> +      "-DVENV_BIN_PYTHON=$(pwd)/aotriton-venv/bin/python"
> +    )
> +  '';

:+1:
