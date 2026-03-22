From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncstdlib: 3.13.3 -> 3.14.0
Date: Sun, 22 Mar 2026 00:09:38 +0000
Message-ID: <501837.rc2970589199@nixpkgs.nixlore.dev>
In-Reply-To: <501837.patch.526dd7996acb@nixpkgs.nixlore.dev>
References: <501837@nixpkgs.nixlore.dev> <501837.patch.526dd7996acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501837#discussion_r2970589199
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncstdlib/default.nix b/pkgs/development/python-modules/asyncstdlib/default.nix
> @@ -10,17 +10,14 @@
> [...]
>  buildPythonPackage (finalAttrs: {
>    pname = "asyncstdlib";
> -  version = "3.13.3";
> +  version = "3.14.0";
>    pyproject = true;
>  
> -  # https://github.com/maxfischer2781/asyncstdlib/issues/189
> -  disabled = pythonAtLeast "3.14";

Remove `pythonAtLeast` from inputs.
