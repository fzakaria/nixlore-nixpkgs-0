From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Thu, 11 Sep 2025 17:51:04 +0000
Message-ID: <439723.rc2341922568@nixpkgs.nixlore.dev>
In-Reply-To: <439723.patch.5fcf09051edc@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.patch.5fcf09051edc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2341922568
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-macros-test/default.nix b/pkgs/development/python-modules/mkdocs-macros-test/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "mkdocs-macros-test";
> +  version = "0.1.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "mkdocs-macros-test";
> +    inherit version;

```suggestion
   inherit pname version;
```
