From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.13.1 -> 3.33.0
Date: Thu, 12 Nov 2026 07:34:17 +0000
Message-ID: <585902.rc4547579666@nixpkgs.nixlore.dev>
In-Reply-To: <585902.rc4529348058@nixpkgs.nixlore.dev>
References: <585902@nixpkgs.nixlore.dev> <585902.rc4529348058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585902#discussion_r4547579666
X-GitHub-Login: VTimofeenko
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

The comment in question predates this PR and was part of the #445841 . If "required by some plugins" is fine and won't raise any additional questions, sure.
