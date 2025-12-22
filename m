From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.frama-c-lreplay: init at 0.1.1
Date: Mon, 22 Dec 2025 13:55:48 +0000
Message-ID: <471626.rc2639957830@nixpkgs.nixlore.dev>
In-Reply-To: <471626.rc2631534489@nixpkgs.nixlore.dev>
References: <471626@nixpkgs.nixlore.dev> <471626.rc2631534489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471626#discussion_r2639957830
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/frama-c-lreplay/default.nix b/pkgs/development/ocaml-modules/frama-c-lreplay/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeBuildInputs = [
> +    menhir
> +  ];
> +
> +  propagatedBuildInputs = [
> +    dune-site
> +    frama-c
> +  ];

I believed they were but after testing it seems they're not. Fixed.
