From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Wed, 03 Sep 2025 02:30:24 +0000
Message-ID: <439723.rc2317603426@nixpkgs.nixlore.dev>
In-Reply-To: <439723.patch.5fcf09051edc@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.patch.5fcf09051edc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2317603426
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix b/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      --replace-fail 'brew' 'false'
> +  '';
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  nativeBuildInputs = [

```suggestion
  nativeCheckInputs = [
```
I would put this below `pythonImportsCheck`.
