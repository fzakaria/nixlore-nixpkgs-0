From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libcst: 1.8.5 -> 1.8.6
Date: Sun, 16 Nov 2025 12:52:51 +0000
Message-ID: <460379.rc2531936974@nixpkgs.nixlore.dev>
In-Reply-To: <460379.rc2529516234@nixpkgs.nixlore.dev>
References: <460379@nixpkgs.nixlore.dev> <460379.rc2529516234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460379#discussion_r2531936974
X-GitHub-Login: bengsparks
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

That's odd, these tests failed when I tested them under darwin
