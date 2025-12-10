From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{promtheus,-app}: 1.2 -> 1.3
Date: Wed, 10 Dec 2025 06:09:08 +0000
Message-ID: <469177.rc2605328238@nixpkgs.nixlore.dev>
In-Reply-To: <469177.rc2603067577@nixpkgs.nixlore.dev>
References: <469177@nixpkgs.nixlore.dev> <469177.rc2603067577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469177#discussion_r2605328238
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/prometheus/default.nix b/pkgs/development/ocaml-modules/prometheus/default.nix
> @@ -4,32 +4,30 @@
> [...]
>  }:
>  
>  buildDunePackage rec {
>    pname = "prometheus";
> -  version = "1.2";
> +  version = "1.3";
>  
>    src = fetchurl {

This is wrong. Please revert this change.
