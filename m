From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: 0.28.0 -> 0.28.1
Date: Thu, 16 Jul 2026 23:01:46 +0000
Message-ID: <542692.rc3599409664@nixpkgs.nixlore.dev>
In-Reply-To: <542692.patch.bff275dfcb3c@nixpkgs.nixlore.dev>
References: <542692@nixpkgs.nixlore.dev> <542692.patch.bff275dfcb3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542692#discussion_r3599409664
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -235,16 +234,15 @@ buildPythonPackage (finalAttrs: {
> [...]
>      pydantic
>      pyyaml
>      requests
>      sentry-sdk
>      setproctitle
> -    # setuptools is necessary since pkg_resources is required at runtime.
> -    setuptools
> +    # packaging is required at runtime

Can we make an upstream PR adding it to dependencies?
