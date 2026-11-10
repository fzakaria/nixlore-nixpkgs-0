From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.13.1 -> 3.33.0
Date: Tue, 10 Nov 2026 19:22:45 +0000
Message-ID: <585902.rc4529449550@nixpkgs.nixlore.dev>
In-Reply-To: <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
References: <585902@nixpkgs.nixlore.dev> <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585902#discussion_r4529449550
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -85,53 +135,55 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    "test_output_file_missing_parent_raises"
>    ];
> 
>    disabledTestPaths = [
> +    # importlib.metadata.version("snowflake-cli") resolves to a placeholder
> +    # ("1.2.3") instead of the real version -- hatch-vcs can't derive a
> +    # version from git tags/history since fetchFromGitHub gives a plain
> +    # tarball with no `.git` metadata.

Please learn and follow our conventions. (You don't have to explain every error.)
