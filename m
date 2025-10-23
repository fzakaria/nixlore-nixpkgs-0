From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Thu, 23 Oct 2025 13:36:04 +0000
Message-ID: <444225.rc2455168276@nixpkgs.nixlore.dev>
In-Reply-To: <444225.rc2455049178@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev> <444225.rc2455049178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#discussion_r2455168276
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
> @@ -68,8 +68,14 @@ buildPythonPackage rec {
>    ++ lib.flatten (builtins.attrValues optional-dependencies);
>    versionCheckProgramArg = "--version";
>  
> +  preCheck = ''
> +    export PATH="$PATH:$out/bin";
> +  '';
> +

```
[0/2212 built, 16/1243/3675 copied (6978.5/37062.5 MiB), 1611.0/9286.8 MiB DL] fetching source from https:
```

Damn. I wish I would have purchased slightly bigger hard disk for my Macbook but there's still enough room for this.
