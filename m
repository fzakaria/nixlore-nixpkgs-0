From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.wasm: clean-up
Date: Fri, 07 Aug 2026 17:29:41 +0000
Message-ID: <550135.rc3737592893@nixpkgs.nixlore.dev>
In-Reply-To: <550135.patch.c0d425c553ca@nixpkgs.nixlore.dev>
References: <550135@nixpkgs.nixlore.dev> <550135.patch.c0d425c553ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550135#discussion_r3737592893
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/wasm/default.nix b/pkgs/development/ocaml-modules/wasm/default.nix
> @@ -1,12 +1,10 @@
> [...]
> -  stdenv,
>    fetchFromGitHub,
>    menhir,
> -  odoc,
>    buildDunePackage,
>  }:
> -buildDunePackage rec {
> +buildDunePackage (self: {

nit: the standard practice is finalAttrs but otherwise lgtm
