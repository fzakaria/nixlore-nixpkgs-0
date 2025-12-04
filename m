From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.melange:_6.0.0_=E2=86=92_6.0.1?=
Date: Thu, 04 Dec 2025 19:13:53 +0000
Message-ID: <467385.rc2590265747@nixpkgs.nixlore.dev>
In-Reply-To: <467385.rc2590264364@nixpkgs.nixlore.dev>
References: <467385@nixpkgs.nixlore.dev> <467385.rc2590264364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467385#discussion_r2590265747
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

the one for ocaml 5.3 builds fine on darwin
