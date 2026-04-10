From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_mikmatch: init at 1.3
Date: Fri, 10 Apr 2026 22:09:57 +0000
Message-ID: <474702.rc3066955516@nixpkgs.nixlore.dev>
In-Reply-To: <474702.rc2852669139@nixpkgs.nixlore.dev>
References: <474702@nixpkgs.nixlore.dev> <474702.rc2852669139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474702#discussion_r3066955516
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      })
> +    ];
> +    postPatch = ''
> +      mv src/ppx_regexp.ml src/ppx_mikmatch.ml
> +      mv tests/test_ppx_regexp.ml tests/test_ppx_mikmatch.ml
> +      mv tests/test_ppx_regexp_module.ml tests/test_ppx_mikmatch_module.ml
> +      mv tests/test_ppx_regexp_unused.ml tests/test_ppx_mikmatch_unused.ml
> +    '';

Ok, upgraded to 1.3
