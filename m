From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.uring:_2.7.0_=E2=86=92_2.15.0;_oc?= =?utf-8?q?amlPackages.eio:_1.3_=E2=86=92_1.4?=
Date: Mon, 27 Jul 2026 15:00:11 +0000
Message-ID: <524459.rc3658359109@nixpkgs.nixlore.dev>
In-Reply-To: <524459.rc3657893998@nixpkgs.nixlore.dev>
References: <524459@nixpkgs.nixlore.dev> <524459.rc3657893998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524459#discussion_r3658359109
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/eio/default.nix b/pkgs/development/ocaml-modules/eio/default.nix
> @@ -52,6 +53,8 @@ buildDunePackage {
>      inherit (param) hash;
>    };
>  
> +  buildInputs = lib.optional (lib.versionAtLeast finalAttrs.version "1.4") dune-configurator;

I would think so, except it seems the other OCaml packages have it as a `buildInputs` 🤷
