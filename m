From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_regexp: init at 0.5.1
Date: Wed, 25 Feb 2026 10:13:01 +0000
Message-ID: <474701.rc2852089570@nixpkgs.nixlore.dev>
In-Reply-To: <474701.rc2655423194@nixpkgs.nixlore.dev>
References: <474701@nixpkgs.nixlore.dev> <474701.rc2655423194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474701#discussion_r2852089570
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_regexp/default.nix b/pkgs/development/ocaml-modules/ppx_regexp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      (fetchpatch {
> +        url = "https://github.com/paurkedal/ppx_regexp/commit/2a629ef9a3ea30c31228c17d0f85e9b9ca65e7e7.patch";
> +        hash = "sha256-B3j2uzSXSdiQ7JbQdo98YWFwbpmSdcbmMpyFHaYfP3U=";
> +      })
> +    ]
> +    ++ lib.optional (lib.versionAtLeast ppxlib.version "0.36") (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/paurkedal/ppx_regexp/pull/17.patch";
> +      hash = "sha256-ArzwTZvDXSKP9GX2GnksrP8IzT/wWliKpGArsi4ClpY=";

Fixed.
