From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.django-filter: 25.1 -> 25.2
Date: Wed, 15 Apr 2026 22:37:24 +0000
Message-ID: <476880.rc3089799252@nixpkgs.nixlore.dev>
In-Reply-To: <476880.patch.f703360eff32@nixpkgs.nixlore.dev>
References: <476880@nixpkgs.nixlore.dev> <476880.patch.f703360eff32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476880#discussion_r3089799252
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint-django/default.nix b/pkgs/development/python-modules/pylint-django/default.nix
> @@ -38,22 +38,22 @@ buildPythonPackage rec {
> [...]
> +  # disabledTests = [
> +  #   # AttributeError: module 'pylint.interfaces' has no attribute 'IAstroidChecker'
> +  #   "test_migrations_plugin"
> +  #   "func_noerror_model_unicode_lambda"
> +  #   "test_linter_should_be_pickleable_with_pylint_django_plugin_installed"
> +  #   "func_noerror_model_fields"
> +  #   "func_noerror_form_fields"
> +  # ];

```suggestion
```
