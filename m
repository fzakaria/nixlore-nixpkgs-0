From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.atopile: skip failing test, cleanup
Date: Tue, 06 Jan 2026 09:14:20 +0000
Message-ID: <477314.rc2664218051@nixpkgs.nixlore.dev>
In-Reply-To: <477314.patch.84d125d0b66d@nixpkgs.nixlore.dev>
References: <477314@nixpkgs.nixlore.dev> <477314.patch.84d125d0b66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477314#discussion_r2664218051
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -143,7 +144,9 @@ buildPythonPackage rec {
>      pytest-datafiles
>      pytest-timeout
>      hypothesis
> +    versionCheckHook
>    ];
> +  versionCheckProgramArg = "--version";

```suggestion
```
