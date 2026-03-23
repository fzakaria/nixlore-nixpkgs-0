From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.malfunction: init at 0.7.1
Date: Mon, 23 Mar 2026 10:35:29 +0000
Message-ID: <501182.rc2974192865@nixpkgs.nixlore.dev>
In-Reply-To: <501182.patch.e9d4ea743611@nixpkgs.nixlore.dev>
References: <501182@nixpkgs.nixlore.dev> <501182.patch.e9d4ea743611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501182#discussion_r2974192865
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/malfunction/default.nix b/pkgs/development/ocaml-modules/malfunction/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    findlib
> +  ];
> +
> +  meta = {
> +    homepage = "http://github.com/stedolan/malfunction";
> +    description = "Malfunction is a high-performance, low-level untyped program representation, designed as a target for compilers of functional programming languages.";
> +    license = lib.licenses.lgpl21;
> +    maintainers = with lib.maintainers; [ _4ever2 ];

Is the `_` intended ?
