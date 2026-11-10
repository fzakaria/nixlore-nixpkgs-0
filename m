From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.13.1 -> 3.33.0
Date: Tue, 10 Nov 2026 19:18:28 +0000
Message-ID: <585902.rc4529405133@nixpkgs.nixlore.dev>
In-Reply-To: <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
References: <585902@nixpkgs.nixlore.dev> <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585902#discussion_r4529405133
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -85,53 +135,55 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # The error is rendered through a rich panel that word-wraps the long
> +    # temp-dir path; macOS's default pytest tmp dirs
> +    # (/private/var/folders/.../pytest-of-.../...) are long enough that the
> +    # wrap point lands inside "does not exist" itself, splitting the string
> +    # this test asserts on. Linux's shorter /tmp/pytest-... paths don't hit
> +    # this.

```suggestion
```

These long explanations interfere with reading the file. We use 1-2 lines at most, preferably with the actual error message (line 1) and additional context (line 2).
