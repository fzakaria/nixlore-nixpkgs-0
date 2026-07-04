From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xarray: 2026.04.0 -> unstable-2026-07-03
Date: Sat, 04 Jul 2026 16:04:41 +0000
Message-ID: <538425.rc3523474925@nixpkgs.nixlore.dev>
In-Reply-To: <538425.patch.a626a9e73318@nixpkgs.nixlore.dev>
References: <538425@nixpkgs.nixlore.dev> <538425.patch.a626a9e73318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538425#discussion_r3523474925
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
> @@ -40,39 +39,26 @@
> [...]
> -  ];
> -
>    postPatch = ''
>      # don't depend on pytest-mypy-plugins
>      sed -i "/--mypy-/d" pyproject.toml
>    '';
>  
> +

Oops
