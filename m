From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.malfunction: init at 0.7.1
Date: Mon, 23 Mar 2026 15:36:50 +0000
Message-ID: <501182.rc2975845739@nixpkgs.nixlore.dev>
In-Reply-To: <501182.patch.e9d4ea743611@nixpkgs.nixlore.dev>
References: <501182@nixpkgs.nixlore.dev> <501182.patch.e9d4ea743611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501182#discussion_r2975845739
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/malfunction/default.nix b/pkgs/development/ocaml-modules/malfunction/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    findlib
> +    zarith
> +    ppx_optcomp
> +    cppo
> +  ];
> +  nativeBuildInputs = [
> +    ocaml
> +    cppo

Only `cppo` is needed here.
