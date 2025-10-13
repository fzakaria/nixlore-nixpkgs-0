From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.oui: init at 0-unstable-2025-10-08
Date: Mon, 13 Oct 2025 14:36:35 +0000
Message-ID: <451607.rc2426540609@nixpkgs.nixlore.dev>
In-Reply-To: <451607.rc2426420150@nixpkgs.nixlore.dev>
References: <451607@nixpkgs.nixlore.dev> <451607.rc2426420150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451607#discussion_r2426540609
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opam-client/default.nix b/pkgs/development/ocaml-modules/opam-client/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    opam-0install-cudf
> +    opam-format
> +    opam-repository
> +    opam-solver
> +    opam-state
> +    re
> +    z3
> +  ];

ahhh so this is the reason why i had to bring all transitive deps into `buildInputs`, didn't realize this until now

i think i'll need to update the docs a bit here to better distinguish the use of `propagatedBuildInputs` vs `buildInputs` 

https://github.com/NixOS/nixpkgs/blob/c3620656be21322f2426e8cd1bdba7bed8b31326/doc/languages-frameworks/ocaml.section.md?plain=1#L36

thx a lot!
