From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cwltool: 3.1.20250110105449 -> 3.1.20250925164626
Date: Wed, 29 Oct 2025 00:24:27 +0000
Message-ID: <448423.rc2471422512@nixpkgs.nixlore.dev>
In-Reply-To: <448423.rc2450237634@nixpkgs.nixlore.dev>
References: <448423@nixpkgs.nixlore.dev> <448423.rc2450237634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448423#discussion_r2471422512
X-GitHub-Login: Sigmanificient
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

Mypy not longer seems to be present in the upstream source, so this might be removed in the next release
