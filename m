From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_mikmatch: init at 1.3
Date: Wed, 25 Feb 2026 09:24:55 +0000
Message-ID: <474702.rc2851827391@nixpkgs.nixlore.dev>
In-Reply-To: <474702.patch.2234319e750b@nixpkgs.nixlore.dev>
References: <474702@nixpkgs.nixlore.dev> <474702.patch.2234319e750b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474702#discussion_r2851827391
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      mv tests/test_ppx_regexp.ml tests/test_ppx_mikmatch.ml
> +      mv tests/test_ppx_regexp_module.ml tests/test_ppx_mikmatch_module.ml
> +      mv tests/test_ppx_regexp_unused.ml tests/test_ppx_mikmatch_unused.ml
> +    '';
> +  };
> +  nativeBuildInputs = [ menhir ];
> +  propagatedBuildInputs = [
> +    menhirLib

I think this line should be removed.
