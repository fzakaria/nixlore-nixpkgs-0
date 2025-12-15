From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywal16: fix missing dependency; allow build with backends
Date: Mon, 15 Dec 2025 07:44:01 +0000
Message-ID: <470945.rc2618330944@nixpkgs.nixlore.dev>
In-Reply-To: <470945.patch.37db893943ff@nixpkgs.nixlore.dev>
References: <470945@nixpkgs.nixlore.dev> <470945.patch.37db893943ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470945#discussion_r2618330944
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/haishoku/default.nix b/pkgs/development/python-modules/haishoku/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-LSoZopCaM5vbknGS9gG13OZIgghgqJvPtktUkBCH04Q=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ pillow ];
> +
> +  # no test

The comment "no test" should be more specific. Consider changing it to "no tests in source distribution" or "tests not included in PyPI release" if tests exist in the repository but not in the sdist, or "package has no tests" if there are no tests at all.
```suggestion
  # package has no tests
```
