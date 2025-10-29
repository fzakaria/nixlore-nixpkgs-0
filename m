From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cwltool: 3.1.20250110105449 -> 3.1.20250925164626
Date: Wed, 29 Oct 2025 01:23:20 +0000
Message-ID: <448423.rc2471494169@nixpkgs.nixlore.dev>
In-Reply-To: <448423.rc2450237634@nixpkgs.nixlore.dev>
References: <448423@nixpkgs.nixlore.dev> <448423.rc2450237634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448423#discussion_r2471494169
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
> @@ -1,57 +1,39 @@
> [...]
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace-fail "prov == 1.5.1" "prov" \
> -      --replace-fail '"schema-salad >= 8.7, < 9",' '"schema-salad",' \
>        --replace-fail "PYTEST_RUNNER + " ""
>      substituteInPlace pyproject.toml \
> -      --replace-fail "mypy==1.14.1" "mypy"
> +      --replace-fail "mypy==1.18.2" "mypy"

It's still there: https://github.com/common-workflow-language/cwltool/blob/72051e24dbcac09c3c6d17f7ae0e4f0029262f54/pyproject.toml#L5
In general, they have many things in `build-system` that don't seem to belong there.
