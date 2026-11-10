From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.13.1 -> 3.33.0
Date: Tue, 10 Nov 2026 19:28:54 +0000
Message-ID: <585902.rc4529513059@nixpkgs.nixlore.dev>
In-Reply-To: <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
References: <585902@nixpkgs.nixlore.dev> <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585902#discussion_r4529513059
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -85,53 +135,55 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    "tests/stage/test_stage.py::test_execute_with_variables"
> +    "tests/stage/test_stage.py::test_execute_continue_on_error"
> +    "tests/stage/test_stage.py::test_execute_stop_on_error"
> +    # `snow feature` requires `snowflake-ml-python[feature_store]` and
> +    # `snowflake-snowpark-python`, neither is packaged
> +    "tests/feature"
> +    # Tests for upstream's own installers and release channel tooling,
> +    # irrelevant for nixpkgs and need curl, openssl, /dev/tty, etc.

No explanation needed.
