From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_windtrap: init at 0.1.0; ocamlPackages.{matrix,mosaic,toffee}: init at 0.1.0; ocamlPackages.k7: init at 0.9.0; ocamlPackages.{console,console-eio}: init at 0.9.0
Date: Fri, 06 Nov 2026 07:54:32 +0000
Message-ID: <583240.rc4490226869@nixpkgs.nixlore.dev>
In-Reply-To: <583240.patch.c0211631504d@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev> <583240.patch.c0211631504d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240#discussion_r4490226869
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mosaic/matrix.nix b/pkgs/development/ocaml-modules/mosaic/matrix.nix
> @@ -0,0 +1,27 @@
> [...]
> +    ppx_windtrap
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = mosaic.meta // {
> +    description = "Fast, modern terminal toolkit for OCaml";
> +    platforms = lib.filter (p: (lib.systems.elaborate p).parsed.cpu.bits >= 64) ocaml.meta.platforms;

```suggestion
```

This line is redundant (this is already the value of `mosaic.meta.plaftorms`).
