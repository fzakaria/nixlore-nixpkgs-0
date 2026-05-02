From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] simplelogin: init module and package
Date: Sat, 02 May 2026 22:19:47 +0000
Message-ID: <515907.rc3177302837@nixpkgs.nixlore.dev>
In-Reply-To: <515907.patch.6851c104c646@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev> <515907.patch.6851c104c646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907#discussion_r3177302837
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiospamc/default.nix b/pkgs/development/python-modules/aiospamc/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  disabledTestPaths = [
> +    "tests/test_cli.py"
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };

```suggestion
```
That's the default for `buildPythonPackage`.
