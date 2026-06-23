From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: 4.0.2 -> 5.0.1
Date: Tue, 23 Jun 2026 09:16:36 +0000
Message-ID: <510112.rc3458484272@nixpkgs.nixlore.dev>
In-Reply-To: <510112.rc3458432240@nixpkgs.nixlore.dev>
References: <510112@nixpkgs.nixlore.dev> <510112.rc3458432240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510112#discussion_r3458484272
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
> @@ -100,22 +96,20 @@ buildPythonPackage (finalAttrs: {
> [...]
>  
>    disabledTests = [
> +    "test_output_file_option"
> +    "test_remove_overlap_otf"
> +    "test_remove_overlap_type1_cff"
> +    "test_remove_overlap_ufo"
> +    "test_sparse_mmotf"
> +    "test_ufo3_masters"

I don't know why they fail
