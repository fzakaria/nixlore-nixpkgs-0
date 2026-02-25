From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_mikmatch: init at 1.3
Date: Wed, 25 Feb 2026 10:15:25 +0000
Message-ID: <474702.rc2852101942@nixpkgs.nixlore.dev>
In-Reply-To: <474702.rc2851818621@nixpkgs.nixlore.dev>
References: <474702@nixpkgs.nixlore.dev> <474702.rc2851818621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474702#discussion_r2852101942
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ppxlib,
> +  re,
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "ppx_mikmatch";
> +  version = "1.1";
> +  minimalOCamlVersion = "4.02.3";

If fact `minimalOCamlVersion` should be set, to at least `"5.3"`.
