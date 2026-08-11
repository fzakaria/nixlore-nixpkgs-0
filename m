From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.wasm: clean-up
Date: Tue, 11 Aug 2026 09:10:24 +0000
Message-ID: <550135.rc3756629126@nixpkgs.nixlore.dev>
In-Reply-To: <550135.rc3737592893@nixpkgs.nixlore.dev>
References: <550135@nixpkgs.nixlore.dev> <550135.rc3737592893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550135#discussion_r3756629126
X-GitHub-Login: vbgl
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

Alright. Done.
