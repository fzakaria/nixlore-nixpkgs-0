From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Thu, 29 Jan 2026 16:46:13 +0000
Message-ID: <484655.rc2742577241@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737135774@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737135774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2742577241
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cmdliner/default.nix b/pkgs/development/ocaml-modules/cmdliner/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://erratique.ch/software/cmdliner";
> +    description = "OCaml module for the declarative definition of command line interfaces";
> +    license = lib.licenses.isc;
> +    inherit (ocaml.meta) platforms;
> +    maintainers = [ lib.maintainers.vbgl ];

Right. Removing this line has been done on purpose.
