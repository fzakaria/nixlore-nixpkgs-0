From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.grace: init at 0.3.0
Date: Fri, 26 Jun 2026 10:43:39 +0000
Message-ID: <535549.rc3480826192@nixpkgs.nixlore.dev>
In-Reply-To: <535549.patch.26f41474f631@nixpkgs.nixlore.dev>
References: <535549@nixpkgs.nixlore.dev> <535549.patch.26f41474f631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535549#discussion_r3480826192
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/grace/default.nix b/pkgs/development/ocaml-modules/grace/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  checkInputs = [
> +    core
> +    ppx_jane
> +    dedent
> +  ];
> +
> +  doCheck = true;

can be removed
