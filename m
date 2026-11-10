From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.13.1 -> 3.33.0
Date: Tue, 10 Nov 2026 19:13:33 +0000
Message-ID: <585902.rc4529348058@nixpkgs.nixlore.dev>
In-Reply-To: <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
References: <585902@nixpkgs.nixlore.dev> <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585902#discussion_r4529348058
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -6,48 +6,93 @@
> [...]
> +  dependencies =
> +    with python3Packages;
> +    [
> +      configobj
> +      gitpython
> +      id
> +      jinja2
> +      # Upstream code is using `pip` as a python module in some Snowpark-related

Replace with the inline short comment on `pip`.The LLM explanation isn't helpful.
