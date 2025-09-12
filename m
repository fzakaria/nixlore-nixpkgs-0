From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Fri, 12 Sep 2025 19:23:40 +0000
Message-ID: <439723.rc2345232669@nixpkgs.nixlore.dev>
In-Reply-To: <439723.patch.c8757324a48e@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.patch.c8757324a48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2345232669
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/super-collections/default.nix b/pkgs/development/python-modules/super-collections/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  setuptools,
> +  hjson,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "super-collections";
> +  version = "0.5.3";

```suggestion
  version = "0.5.4";
```
