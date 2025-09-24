From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter-language-pack: 0.9.0 -> 0.9.1
Date: Wed, 24 Sep 2025 12:53:56 +0000
Message-ID: <445773.rc2375698588@nixpkgs.nixlore.dev>
In-Reply-To: <445773.patch.84bfb39f28ec@nixpkgs.nixlore.dev>
References: <445773@nixpkgs.nixlore.dev> <445773.patch.84bfb39f28ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445773#discussion_r2375698588
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
> @@ -28,18 +29,23 @@ buildPythonPackage rec {
> [...]
> -      --replace-fail "setuptools>=80.9.0" "setuptools>=78.1.0" \
> -      --replace-fail "typing-extensions>=4.14.0" "typing-extensions>=4.13.2"
> +      --replace-fail "typing-extensions>=4.15.0" "typing-extensions>=4.14.1"
>    '';
>  
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pythonRelaxDepsHook

```suggestion
```
It's always provided by `buildPythonPackage`.
