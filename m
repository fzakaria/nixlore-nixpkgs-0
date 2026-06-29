From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.grace: init at 0.3.0
Date: Mon, 29 Jun 2026 13:04:14 +0000
Message-ID: <535549.rc3491891432@nixpkgs.nixlore.dev>
In-Reply-To: <535549.patch.26f41474f631@nixpkgs.nixlore.dev>
References: <535549@nixpkgs.nixlore.dev> <535549.patch.26f41474f631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535549#discussion_r3491891432
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/grace/default.nix b/pkgs/development/ocaml-modules/grace/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fmt,
> +  iter,
> +  uutf,
> +  sexplib,
> +  ppx_sexp_conv,
> +  core,
> +  ppx_jane,
> +  dedent,

```suggestion
  dedent ? null,
```

This fixes evaluation with old versions of OCaml.
