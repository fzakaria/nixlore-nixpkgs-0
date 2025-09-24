From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter-language-pack: 0.9.0 -> 0.9.1
Date: Wed, 24 Sep 2025 13:04:06 +0000
Message-ID: <445773.rc2375729425@nixpkgs.nixlore.dev>
In-Reply-To: <445773.rc2375698588@nixpkgs.nixlore.dev>
References: <445773@nixpkgs.nixlore.dev> <445773.rc2375698588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445773#discussion_r2375729425
X-GitHub-Login: yzx9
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

thanks, got it
