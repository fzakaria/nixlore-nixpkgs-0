From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.frama-c-lreplay: init at 0.1.1
Date: Thu, 18 Dec 2025 15:24:59 +0000
Message-ID: <471626.rc2631534489@nixpkgs.nixlore.dev>
In-Reply-To: <471626@nixpkgs.nixlore.dev>
References: <471626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471626#discussion_r2631534489
X-GitHub-Login: vbgl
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

Should these libraries really be propagated?
