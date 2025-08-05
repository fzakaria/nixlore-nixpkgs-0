From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.logs:_0.8.0_=E2=86=92_0.9.0;_refa?= =?utf-8?q?ctor_to_buildTokpkg?=
Date: Tue, 05 Aug 2025 10:32:16 +0000
Message-ID: <430848.rc2253927148@nixpkgs.nixlore.dev>
In-Reply-To: <430848.patch.0d09262e2f92@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev> <430848.patch.0d09262e2f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848#discussion_r2253927148
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
> @@ -1,87 +1,79 @@
> [...]
>    lib,
>    stdenv,
> -  fetchurl,
> +  fetchzip,
>    ocaml,
> -  findlib,
> -  ocamlbuild,
> +  version ? if lib.versionAtLeast ocaml.version "4.13" then "0.9.0" else "0.8.0",

```suggestion
  version ? if lib.versionAtLeast ocaml.version "4.14" then "0.9.0" else "0.8.0",
```
