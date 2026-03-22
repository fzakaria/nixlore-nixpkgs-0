From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.escapism: fix build, enable tests, cleanup
Date: Sun, 22 Mar 2026 01:42:41 +0000
Message-ID: <501757.rc2970655224@nixpkgs.nixlore.dev>
In-Reply-To: <501757.rc2970548017@nixpkgs.nixlore.dev>
References: <501757@nixpkgs.nixlore.dev> <501757.rc2970548017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501757#discussion_r2970655224
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/escapism/default.nix b/pkgs/development/python-modules/escapism/default.nix
> @@ -2,18 +2,25 @@
> [...]
>  
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
>    # No tests distributed
>    doCheck = false;

```
============================= test session starts ==============================
platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/escapism-1.1.0
configfile: pyproject.toml
collected 40 items

tests/test_escapism.py .....                                             [ 12%]
tests/test_slugs.py ...................................                  [100%]

============================== 40 passed in 0.03s ==============================
```

i guess comment about "no tests distributed" was outdated
