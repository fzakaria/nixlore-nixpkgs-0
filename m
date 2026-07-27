From: "gquetel" <gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.confluent-kafka: 2.13.0 -> 2.15.0
Date: Mon, 27 Jul 2026 07:15:49 +0000
Message-ID: <545857.rc3655104962@nixpkgs.nixlore.dev>
In-Reply-To: <545857.r4784536699@nixpkgs.nixlore.dev>
References: <545857@nixpkgs.nixlore.dev> <545857.r4784536699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545857#discussion_r3655104962
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow-skinny/default.nix b/pkgs/development/python-modules/mlflow-skinny/default.nix
> @@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
>  
>    sourceRoot = "${finalAttrs.src.name}/libs/skinny";
>  
> -  build-system = [ setuptools ];
> +  build-system = [ setuptools_80 ];

Could you add a comment about why we need to pin setuptools ?
