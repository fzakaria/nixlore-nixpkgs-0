From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jax: 0.10.0 -> 0.10.2
Date: Sun, 28 Jun 2026 22:30:51 +0000
Message-ID: <527987.rc3488636491@nixpkgs.nixlore.dev>
In-Reply-To: <527987.rc3488531836@nixpkgs.nixlore.dev>
References: <527987@nixpkgs.nixlore.dev> <527987.rc3488531836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527987#discussion_r3488636491
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -197,11 +201,17 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    "orbax/checkpoint/testing/local_path_test.py"
>      "orbax/checkpoint/transform_utils_test.py"
> -    "orbax/checkpoint/_src/handlers/standard_checkpoint_handler_test.py"
>    ];
>  
> +  # enabledTestPaths = [
> +  # ];
> +

Good catch. Fixed.
