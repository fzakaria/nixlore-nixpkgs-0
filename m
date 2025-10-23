From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.camlp5:_8.03.2_=E2=86=92_8.04.00?=
Date: Thu, 23 Oct 2025 11:29:25 +0000
Message-ID: <454641.rc2454807988@nixpkgs.nixlore.dev>
In-Reply-To: <454641.patch.e9fc04cf0f23@nixpkgs.nixlore.dev>
References: <454641@nixpkgs.nixlore.dev> <454641.patch.e9fc04cf0f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454641#discussion_r2454807988
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/camlp5/default.nix b/pkgs/development/tools/ocaml/camlp5/default.nix
> @@ -14,92 +14,85 @@
> [...]
> +        lib.versionAtLeast ocaml.version "5.04" && !lib.versionAtLeast finalAttrs.version "8.04.00";
> +      description = "Preprocessor-pretty-printer for OCaml";
> +      longDescription = ''
> +        Camlp5 is a preprocessor and pretty-printer for OCaml programs.
> +        It also provides parsing and printing tools.
> +      '';
> +      homepage = "https://camlp5.github.io/";
> +      license = licenses.bsd3;

```suggestion
      license = lib.licenses.bsd3;
```
