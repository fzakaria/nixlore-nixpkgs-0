From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Wed, 28 Jan 2026 23:26:18 +0000
Message-ID: <484655.rc2739029344@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737135774@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737135774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2739029344
X-GitHub-Login: eureka-cpu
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

Ah, previously there was a lib.versionAtLeast for ocaml.version.
```nix
broken = !(lib.versionAtLeast ocaml.version "4.08");
```
