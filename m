From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyhanko: 0.31.0 -> 0.33.0
Date: Wed, 11 Feb 2026 17:23:16 +0000
Message-ID: <489358.rc2794536449@nixpkgs.nixlore.dev>
In-Reply-To: <489358.patch.220a7a5d04b7@nixpkgs.nixlore.dev>
References: <489358@nixpkgs.nixlore.dev> <489358.patch.220a7a5d04b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489358#discussion_r2794536449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
> @@ -134,29 +130,28 @@ buildPythonPackage rec {
> [...]
> -    "test_no_certificates"
> -    "test_ocsp_without_nextupdate_embed"
> +    # "test_detached_cms_with_duplicated_attr"
> +    # "test_detached_cms_with_wrong_tst"
> +    # "test_diff_analysis_add_extensions_dict"
> +    # "test_diff_analysis_update_indirect_extensions_not_all_path"
> +    # "test_no_certificates"
> +    # "test_ocsp_without_nextupdate_embed"

Whats up whit those?
