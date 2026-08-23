From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.skidl: fix build
Date: Sun, 23 Aug 2026 23:29:41 +0000
Message-ID: <535053.rc3839888991@nixpkgs.nixlore.dev>
In-Reply-To: <535053.patch.5b08d69612e5@nixpkgs.nixlore.dev>
References: <535053@nixpkgs.nixlore.dev> <535053.patch.5b08d69612e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535053#discussion_r3839888991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skidl/default.nix b/pkgs/development/python-modules/skidl/default.nix
> @@ -21,16 +21,15 @@ buildPythonPackage rec {
> [...]
>      graphviz
>      sexpdata
> +    simp-sexp
>    ];
>  
>    # Checks require availability of the kicad symbol libraries.
>    doCheck = false;
> -  pythonImportsCheck = [ "skidl" ];

Why was this removed?
