From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libcst: 1.8.5 -> 1.8.6
Date: Sun, 16 Nov 2025 15:19:45 +0000
Message-ID: <460379.rc2532023487@nixpkgs.nixlore.dev>
In-Reply-To: <460379.rc2529516234@nixpkgs.nixlore.dev>
References: <460379@nixpkgs.nixlore.dev> <460379.rc2529516234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460379#discussion_r2532023487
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

They both are. I just think it's better to disable the entire file rather than all three tests in it because I assume that if any were added in the future they would also fail.
