From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cudd: init at 0.1.3
Date: Fri, 27 Feb 2026 14:11:15 +0000
Message-ID: <494805.rc2864524445@nixpkgs.nixlore.dev>
In-Reply-To: <494805.patch.dd51f3e0fc59@nixpkgs.nixlore.dev>
References: <494805@nixpkgs.nixlore.dev> <494805.patch.dd51f3e0fc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494805#discussion_r2864524445
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cudd/default.nix b/pkgs/development/ocaml-modules/cudd/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  fetchurl,
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "cudd";
> +  version = "0.1.3";
> +
> +  src = fetchgit {

Why not using `fetchFromGitLab`?
