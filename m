From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pytest-asyncio: fix python 3.10 build with backported asyncio runner
Date: Wed, 10 Sep 2025 00:05:59 +0000
Message-ID: <441246.rc2335134185@nixpkgs.nixlore.dev>
In-Reply-To: <441246.patch.db76b39ddd56@nixpkgs.nixlore.dev>
References: <441246@nixpkgs.nixlore.dev> <441246.patch.db76b39ddd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441246#discussion_r2335134185
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports-asyncio-runner/default.nix b/pkgs/development/python-modules/backports-asyncio-runner/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  # Disabling tests due to "ModuleNotFoundError: No module named test.test_asyncio"
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/samypr100/backports.asyncio.runner/releases/tag/v${version}";
> +    description = "Backport of Python 3.11 asyncio.Runner.";

```suggestion
    description = "Backport of Python 3.11 asyncio.Runner";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
