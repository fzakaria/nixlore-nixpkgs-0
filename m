From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: 0.28.0 -> 0.28.1
Date: Sat, 18 Jul 2026 14:47:30 +0000
Message-ID: <542692.rc3608561295@nixpkgs.nixlore.dev>
In-Reply-To: <542692.rc3599409664@nixpkgs.nixlore.dev>
References: <542692@nixpkgs.nixlore.dev> <542692.rc3599409664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542692#discussion_r3608561295
X-GitHub-Login: GaetanLepage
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

Actually, it's already there: https://github.com/wandb/wandb/blob/v0.28.1/pyproject.toml#L22
