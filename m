From: "OlivierNicole" <OlivierNicole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ansi: init at 0.7.0
Date: Fri, 26 Jun 2026 12:02:20 +0000
Message-ID: <535547.rc3481238524@nixpkgs.nixlore.dev>
In-Reply-To: <535547.rc3480815807@nixpkgs.nixlore.dev>
References: <535547@nixpkgs.nixlore.dev> <535547.rc3480815807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535547#discussion_r3481238524
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ansi/default.nix b/pkgs/development/ocaml-modules/ansi/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    tyxml
> +  ];
> +
> +  checkInputs = [
> +    alcotest
> +  ];
> +
> +  doCheck = true;

I don’t think so? [It’s false by default](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-doCheck) in `mkDerivation`, and [I don’t see it being set](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/ocaml/dune.nix) in the definition of `buildDunePackage`.
