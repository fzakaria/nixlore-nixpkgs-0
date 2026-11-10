From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.13.1 -> 3.33.0
Date: Tue, 10 Nov 2026 19:15:09 +0000
Message-ID: <585902.rc4529366759@nixpkgs.nixlore.dev>
In-Reply-To: <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
References: <585902@nixpkgs.nixlore.dev> <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585902#discussion_r4529366759
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -61,9 +106,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    pytestFlags = [
>      "--snapshot-warn-unused"
> +    # Upstream's addopts set `--maxfail=10`, which hides all but the first few
> +    # failures

```suggestion
    # Upstream sets `--maxfail=10`, hiding most failures
```
