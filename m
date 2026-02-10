From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_mikmatch: init at 1.3
Date: Tue, 10 Feb 2026 08:02:19 +0000
Message-ID: <474702.rc2786387207@nixpkgs.nixlore.dev>
In-Reply-To: <474702.rc2784767592@nixpkgs.nixlore.dev>
References: <474702@nixpkgs.nixlore.dev> <474702.rc2784767592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474702#discussion_r2786387207
X-GitHub-Login: vog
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

> Add me to the list as well please

Will do! :+1:
