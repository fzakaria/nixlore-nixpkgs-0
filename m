From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyinterp: init at 2025.8.1
Date: Fri, 29 Aug 2025 03:35:03 +0000
Message-ID: <437926.rc2309042633@nixpkgs.nixlore.dev>
In-Reply-To: <437926.rc2308621197@nixpkgs.nixlore.dev>
References: <437926@nixpkgs.nixlore.dev> <437926.rc2308621197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437926#discussion_r2309042633
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinterp/default.nix b/pkgs/development/python-modules/pyinterp/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    hash = "sha256-9DZIPiqt0JbadeGIkVrg+XuPu4XfVlHm36sBKZ2G7ww=";
> +  };
> +
> +  # Remove the git submodule link to pybind11, patch setup.py build backend and version information
> +  postPatch = ''
> +    if [ -d third_party/pybind11 ]; then
> +      rm -rf third_party/pybind11
> +    fi

Thanks, I have updated it.
