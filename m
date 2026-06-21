From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-memray: init at 1.8.0 ; python314Packages.pyturbojpeg: enable tests
Date: Sun, 21 Jun 2026 20:12:33 +0000
Message-ID: <534001.rc3449002172@nixpkgs.nixlore.dev>
In-Reply-To: <534001.patch.c057afbc4d8e@nixpkgs.nixlore.dev>
References: <534001@nixpkgs.nixlore.dev> <534001.patch.c057afbc4d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534001#discussion_r3449002172
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-memray/default.nix b/pkgs/development/python-modules/pytest-memray/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    flaky
> +    pytest-xdist
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlags = [
> +    # don't run the demo tests
> +    "./tests"

```suggestion
  enabledTestPaths = [
    # don't run the demo tests
    "tests"
```
