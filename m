From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tt-mlir: init at 0.4.0.dev20250920
Date: Tue, 14 Oct 2025 22:51:45 +0000
Message-ID: <444813.rc2430679073@nixpkgs.nixlore.dev>
In-Reply-To: <444813.rc2429241240@nixpkgs.nixlore.dev>
References: <444813@nixpkgs.nixlore.dev> <444813.rc2429241240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444813#discussion_r2430679073
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttnn/default.nix b/pkgs/development/python-modules/ttnn/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  pythonRelaxDeps = [
> +    "numpy"
> +  ];
> +
> +  postUnpack = ''
> +    sed -i -e 's/setuptools==70.1.0/setuptools>=70.1.0/g' \
> +      -e 's/setuptools-scm==8.1.0/setuptools-scm>=8.1.0/g' $sourceRoot/pyproject.toml

> Also not sure why you use sourceRoot here everywhere.

Reduced the amount of `$sourceRoot` in `ttnn`.
