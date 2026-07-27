From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.confluent-kafka: 2.13.0 -> 2.15.0
Date: Mon, 27 Jul 2026 10:04:30 +0000
Message-ID: <545857.rc3656153643@nixpkgs.nixlore.dev>
In-Reply-To: <545857.rc3655108607@nixpkgs.nixlore.dev>
References: <545857@nixpkgs.nixlore.dev> <545857.rc3655108607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545857#discussion_r3656153643
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow-tracing/default.nix b/pkgs/development/python-modules/mlflow-tracing/default.nix
> @@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
>  
>    sourceRoot = "${finalAttrs.src.name}/libs/tracing";
>  
> -  build-system = [ setuptools ];
> +  build-system = [ setuptools_80 ];

relaxed.
