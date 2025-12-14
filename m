From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.11.0 -> 3.13.1
Date: Sun, 14 Dec 2025 13:01:11 +0000
Message-ID: <445841.rc2617061025@nixpkgs.nixlore.dev>
In-Reply-To: <445841.patch.c0495c9f0c19@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev> <445841.patch.c0495c9f0c19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841#discussion_r2617061025
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -55,6 +61,8 @@ python3Packages.buildPythonApplication rec {
>      pytest-httpserver
>    ];
>  
> +  # Add `pip` as a runtime dependency.

```suggestion
```
