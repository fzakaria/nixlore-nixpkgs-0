From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6, pyside6: 6.10 -> 6.11
Date: Mon, 23 Mar 2026 16:09:34 +0000
Message-ID: <502680.rc2976042821@nixpkgs.nixlore.dev>
In-Reply-To: <502680.patch.0698f1c1e614@nixpkgs.nixlore.dev>
References: <502680@nixpkgs.nixlore.dev> <502680.patch.0698f1c1e614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502680#discussion_r2976042821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6-generator/default.nix b/pkgs/development/python-modules/shiboken6-generator/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +      ps.setuptools
> +    ]))
> +  ];
> +
> +  buildInputs = [
> +    llvmPackages.llvm
> +    llvmPackages.libclang
> +    python.pkgs.qt6.qtbase

As we are in python3Packages, why not use qt6 directly?
