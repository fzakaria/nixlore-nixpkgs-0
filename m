From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libcst: 1.8.5 -> 1.8.6
Date: Sat, 15 Nov 2025 03:48:47 +0000
Message-ID: <460379.rc2529516234@nixpkgs.nixlore.dev>
In-Reply-To: <460379.patch.12aea66d5e2f@nixpkgs.nixlore.dev>
References: <460379@nixpkgs.nixlore.dev> <460379.patch.12aea66d5e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460379#discussion_r2529516234
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
> @@ -77,6 +77,8 @@ buildPythonPackage rec {
>      "TypeInferenceProviderTest"
>      # we'd need to run `python -m libcst.codegen.generate all` but shouldn't modify $out
>      "test_codegen_clean_visitor_functions"
> +    "test_codegen_clean_matcher_classes"
> +    "test_codegen_clean_return_types"

```suggestion
  ];
  
  disabledTestPaths = [
    # we'd need to run `python -m libcst.codegen.generate all` but shouldn't modify $out
    "libcst/codegen/tests/test_codegen_clean.py"
```
