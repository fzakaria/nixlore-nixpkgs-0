From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_windtrap: init at 0.1.0; ocamlPackages.{matrix,mosaic,toffee}: init at 0.1.0; ocamlPackages.k7: init at 0.9.0; ocamlPackages.{console,console-eio}: init at 0.9.0
Date: Wed, 04 Nov 2026 17:59:41 +0000
Message-ID: <583240.rc4471277585@nixpkgs.nixlore.dev>
In-Reply-To: <583240.patch.665e47fe253a@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev> <583240.patch.665e47fe253a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240#discussion_r4471277585
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/k7/default.nix b/pkgs/development/ocaml-modules/k7/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    odoc
> +  ];
> +
> +  buildInputs = [
> +    dune-build-info
> +  ];
> +
> +  # 2 logs

same question here: what does 2 logs mean
