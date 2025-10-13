From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.oui: init at 0-unstable-2025-10-08
Date: Mon, 13 Oct 2025 13:50:43 +0000
Message-ID: <451607.rc2426420150@nixpkgs.nixlore.dev>
In-Reply-To: <451607.patch.127aa79cac9a@nixpkgs.nixlore.dev>
References: <451607@nixpkgs.nixlore.dev> <451607.patch.127aa79cac9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451607#discussion_r2426420150
X-GitHub-Login: vbgl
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

```suggestion
  propagatedBuildInputs = [
    base64
    cmdliner
    cudf
    dose3
    opam-format
    opam-repository
    opam-solver
    opam-state
    re
  ];
```
