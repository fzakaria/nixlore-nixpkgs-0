From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.malfunction: init at 0.7.1
Date: Sun, 22 Mar 2026 11:46:11 +0000
Message-ID: <501182.rc2971425644@nixpkgs.nixlore.dev>
In-Reply-To: <501182.rc2971423850@nixpkgs.nixlore.dev>
References: <501182@nixpkgs.nixlore.dev> <501182.rc2971423850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501182#discussion_r2971425644
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/malfunction/default.nix b/pkgs/development/ocaml-modules/malfunction/default.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  fetchzip,
> +  ocaml-ng,
> +}@args:

The convention is to put all packages here directly to avoid having to hardcode an OCaml version and not having to write `with ocaml-ng.ocamlPackages_4_14;` everywhere.
