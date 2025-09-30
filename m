From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.hatch-regex-commit: 0.0.3 -> 0.0.4
Date: Tue, 30 Sep 2025 16:59:29 +0000
Message-ID: <447533.rc2392269082@nixpkgs.nixlore.dev>
In-Reply-To: <447533.patch.3af1d1148d0b@nixpkgs.nixlore.dev>
References: <447533@nixpkgs.nixlore.dev> <447533.patch.3af1d1148d0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447533#discussion_r2392269082
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-regex-commit/default.nix b/pkgs/development/python-modules/hatch-regex-commit/default.nix
> @@ -3,27 +3,23 @@
> [...]
> +    hash = "sha256-xdt3qszigdCudt2+EpUZPkJzL+XQ6TnVEAMm0sV3zwY=";
>    };
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
>        --replace-fail 'dynamic = ["version"]' 'version = "${version}"' \
> -      --replace-fail ', "hatch-regex-commit"' "" \
>        --replace-fail " --cov-report=term-missing --cov-config=pyproject.toml --cov=hatch_regex_commit --cov=tests" ""

It would be nice to use pytest-cov-stub instead.
