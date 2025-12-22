From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.polars: 1.31.0 -> 1.36.1
Date: Mon, 22 Dec 2025 13:26:20 +0000
Message-ID: <472819.rc2639879846@nixpkgs.nixlore.dev>
In-Reply-To: <472819.rc2638162221@nixpkgs.nixlore.dev>
References: <472819@nixpkgs.nixlore.dev> <472819.rc2638162221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472819#discussion_r2639879846
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
> @@ -50,34 +50,27 @@ in
> [...]
>    requiredSystemFeatures = [ "big-parallel" ];
> 
> -  build-system = [ rustPlatform.maturinBuildHook ];
> +  build-system = [
> +    rustPlatform.maturinBuildHook
> +    python.pkgs.build
> +    python.pkgs.setuptools
> +  ];

Ok perfect, thanks!
