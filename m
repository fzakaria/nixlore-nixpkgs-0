From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_mikmatch: init at 1.3
Date: Wed, 25 Feb 2026 09:06:57 +0000
Message-ID: <474702.rc2851739491@nixpkgs.nixlore.dev>
In-Reply-To: <474702.rc2658283067@nixpkgs.nixlore.dev>
References: <474702@nixpkgs.nixlore.dev> <474702.rc2658283067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474702#discussion_r2851739491
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      repo = "ppx_mikmatch";
> +      tag = finalAttrs.version;
> +      hash = "sha256-ZWZ7pJFifI0CDFXJIdIbdbH2VMdy+m2TKRDOl1YdwB0=";
> +    };
> +    patches = lib.optional (lib.versionAtLeast ppxlib.version "0.36") (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/ahrefs/ppx_mikmatch/pull/2.patch";
> +      hash = "sha256-Zr77JnfphOAxtc/lW4KG0/cu9UiRHtnG08FiaEDd+44=";
> +    });

Updated.
