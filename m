From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.13.1 -> 3.33.0
Date: Tue, 10 Nov 2026 19:15:56 +0000
Message-ID: <585902.rc4529375659@nixpkgs.nixlore.dev>
In-Reply-To: <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
References: <585902@nixpkgs.nixlore.dev> <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585902#discussion_r4529375659
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -85,53 +135,55 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -    # RuntimeError: There is no active click context
> -    "test_enhanced_exit_codes_context"
> -
> -    # typer.exceptions.Abort
> -    "test_drop_application_cascade"
> +    # UpdatableModel's wrap-validator that skips validation for templated
> +    # ("<% ... %>") strings no longer runs outermost with pydantic 2.13 --
> +    # a real pydantic-version behavior change, not a sandbox artifact

Summarize in one short, human-written-line
