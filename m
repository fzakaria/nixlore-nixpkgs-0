From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: 3.20.2 -> 3.21.1
Date: Fri, 13 Feb 2026 10:50:41 +0000
Message-ID: <489721.rc2803593978@nixpkgs.nixlore.dev>
In-Reply-To: <489721.patch.6e2f074b050d@nixpkgs.nixlore.dev>
References: <489721@nixpkgs.nixlore.dev> <489721.patch.6e2f074b050d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489721#discussion_r2803593978
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/top-closure/default.nix b/pkgs/development/ocaml-modules/top-closure/default.nix
> @@ -0,0 +1,11 @@
> +{ buildDunePackage, dune_3 }:
> +
> +buildDunePackage {
> +  pname = "top-closure";
> +  inherit (dune_3) version src;
> +  duneVersion = "3";

Same here.
