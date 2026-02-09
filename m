From: "zazedd" <zazedd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_mikmatch: init at 1.3
Date: Mon, 09 Feb 2026 22:09:47 +0000
Message-ID: <474702.rc2784767592@nixpkgs.nixlore.dev>
In-Reply-To: <474702.patch.2234319e750b@nixpkgs.nixlore.dev>
References: <474702@nixpkgs.nixlore.dev> <474702.patch.2234319e750b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474702#discussion_r2784767592
X-GitHub-Login: zazedd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +  checkInputs = [ ounit2 ];
> +  doCheck = true;
> +  meta = {
> +    inherit (finalAttrs.src.meta) homepage;
> +    description = "Matching Regular Expressions with OCaml Patterns using Mikmatch's syntax";
> +    license = lib.licenses.lgpl3Plus;
> +    maintainers = [ lib.maintainers.vog ];

Add me to the list as well please
