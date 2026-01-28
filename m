From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Wed, 28 Jan 2026 23:34:03 +0000
Message-ID: <484655.rc2739047868@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737154701@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737154701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2739047868
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uuidm/default.nix b/pkgs/development/ocaml-modules/uuidm/default.nix
> @@ -34,7 +35,7 @@ stdenv.mkDerivation {
>    configurePlatforms = [ ];
>    buildInputs = [
>      topkg
> -    cmdliner
> +    (if lib.versionAtLeast version "0.9.10" then cmdliner else cmdliner_1)

[My comment above](https://github.com/NixOS/nixpkgs/pull/484655/changes#r2739046058) also refers to this
