From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: move out of ocamlPackages
Date: Mon, 08 Dec 2025 14:27:10 +0000
Message-ID: <468883.rc2598846485@nixpkgs.nixlore.dev>
In-Reply-To: <468883.patch.72b918494c69@nixpkgs.nixlore.dev>
References: <468883@nixpkgs.nixlore.dev> <468883.patch.72b918494c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468883#discussion_r2598846485
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/xdg/default.nix b/pkgs/development/ocaml-modules/xdg/default.nix
> @@ -1,22 +1,19 @@
> [...]
>    dontAddPrefix = true;
>  
> -  meta = with lib; {
> +  meta = {
>      description = "XDG Base Directory Specification";
> -    inherit (dune_3.meta) homepage;
> +    inherit (dune.meta) homepage;
>      maintainers = [ ];

Maintainers should be inherited from `dune` too I guess?
