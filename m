From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.magika: refactor
Date: Sun, 07 Dec 2025 17:46:49 +0000
Message-ID: <468596.rc2596474356@nixpkgs.nixlore.dev>
In-Reply-To: <468596.patch.7303fc6ced8b@nixpkgs.nixlore.dev>
References: <468596@nixpkgs.nixlore.dev> <468596.patch.7303fc6ced8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468596#discussion_r2596474356
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
> @@ -37,18 +47,34 @@ buildPythonPackage rec {
> [...]
> +    "test_magika_module_with_basic"
> +    "test_magika_module_with_all_models"
> +    "test_magika_module_with_previously_missdetected_samples"
> +  ];
> +
>    pythonImportsCheck = [ "magika" ];
>  
>    passthru.tests.version = testers.testVersion { package = magika; };

Use `versionCheckHook`.
