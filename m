From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.qcheck:_0.25_=E2=86=92_0.27?=
Date: Wed, 05 Nov 2025 20:25:54 +0000
Message-ID: <458559.rc2496028735@nixpkgs.nixlore.dev>
In-Reply-To: <458559.patch.752d772b858f@nixpkgs.nixlore.dev>
References: <458559@nixpkgs.nixlore.dev> <458559.patch.752d772b858f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458559#discussion_r2496028735
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/qcheck/core.nix b/pkgs/development/ocaml-modules/qcheck/core.nix
> @@ -2,26 +2,28 @@
> [...]
> +  checkInputs = [ alcotest ];
> +
>    meta = {
>      description = "Core qcheck library";
>      homepage = "https://c-cube.github.io/qcheck/";
>      license = lib.licenses.bsd2;
>      maintainers = [ lib.maintainers.vbgl ];
>    };

doesnt really matter but this file and a couple more under `pkgs/development/ocaml-modules/qcheck/` have extraneous newlines ;)

- https://github.com/vbgl/nixpkgs/blob/752d772b858f8385cc538880823631a1950be911/pkgs/development/ocaml-modules/qcheck/core.nix#L28
- https://github.com/vbgl/nixpkgs/blob/752d772b858f8385cc538880823631a1950be911/pkgs/development/ocaml-modules/qcheck/default.nix#L13
- https://github.com/vbgl/nixpkgs/blob/752d772b858f8385cc538880823631a1950be911/pkgs/development/ocaml-modules/qcheck/ounit.nix#L20
