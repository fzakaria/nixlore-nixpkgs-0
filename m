From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.datalad: 1.3.4 -> 1.7.4
Date: Wed, 04 Nov 2026 10:17:19 +0000
Message-ID: <582474.rc4466299327@nixpkgs.nixlore.dev>
In-Reply-To: <582474.patch.d62a64063034@nixpkgs.nixlore.dev>
References: <582474@nixpkgs.nixlore.dev> <582474.patch.d62a64063034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582474#discussion_r4466299327
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
> @@ -143,12 +151,16 @@ buildPythonPackage (finalAttrs: {
> [...]
>      "test_files_split"
>      "test_gitannex_local"
>      "test_save_hierarchy"
>      "test_recurse_existing"
>      "test_source_candidate_subdataset"
> +    "test_get_subdatasets"
> +    "test_gitrepo_save_all"
> +    "test_ria_postclonecfg"

Nit: keep sorted
