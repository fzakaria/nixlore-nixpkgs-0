From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: 2025.8.4 -> 2025.10.1
Date: Sun, 16 Nov 2025 05:37:56 +0000
Message-ID: <456433.rc2531361987@nixpkgs.nixlore.dev>
In-Reply-To: <456433.patch.5d09bd3b7115@nixpkgs.nixlore.dev>
References: <456433@nixpkgs.nixlore.dev> <456433.patch.5d09bd3b7115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456433#discussion_r2531361987
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-postgres-extra/default.nix b/pkgs/development/python-modules/django-postgres-extra/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    coverage
> +    dj-database-url
> +    freezegun
> +    postgresql
> +    psycopg2
> +    pytest
> +    pytest-benchmark
> +    pytest-cov

We don't test coverage in Nixpkgs. There's `pytest-cov-stub` in case pytest fails with `unrecognized arguments: --cov`. See https://nixos.org/manual/nixpkgs/unstable/#testing-python-packages.
