From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.melange:_6.0.0_=E2=86=92_6.0.1?=
Date: Thu, 04 Dec 2025 19:13:23 +0000
Message-ID: <467385.rc2590264364@nixpkgs.nixlore.dev>
In-Reply-To: <467385.patch.b5244d3cde1c@nixpkgs.nixlore.dev>
References: <467385@nixpkgs.nixlore.dev> <467385.patch.b5244d3cde1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467385#discussion_r2590264364
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/melange/default.nix b/pkgs/development/tools/ocaml/melange/default.nix
> @@ -23,13 +23,13 @@ let
>    versionHash =
>      if lib.versionAtLeast ocaml.version "5.4" then
>        {
> -        version = "6.0.0-54";
> -        hash = "sha256-689OK37ObYhopfcaJ3AmkScGC4lCu3ZOTEM6N+Npvzs=";
> +        version = "6.0.1-54";
> +        hash = "sha256-e1/RIsFsKeAbc2wgQf1Hhta+nyAXIuEP7uatXrU9cLs=";

maybe copied the wrong thing ;)

```
error: build of resolved derivation '/nix/store/q2653g87q1jps7v8fpbqagyb71n39fr0-melange-6.0.1-54.tbz.drv' failed
error: hash mismatch in fixed-output derivation '/nix/store/q2653g87q1jps7v8fpbqagyb71n39fr0-melange-6.0.1-54.tbz.drv':
  specified: sha256-e1/RIsFsKeAbc2wgQf1Hhta+nyAXIuEP7uatXrU9cLs=
        got: sha256-bV5TD8qlLt7wQdm9W0TyhDDBFFo/PdJXGgiscnsBFmc=
```
