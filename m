From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_regexp: init at 0.5.1
Date: Wed, 31 Dec 2025 13:44:10 +0000
Message-ID: <474701.rc2655424562@nixpkgs.nixlore.dev>
In-Reply-To: <474701.patch.d81ef68747dc@nixpkgs.nixlore.dev>
References: <474701@nixpkgs.nixlore.dev> <474701.patch.d81ef68747dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474701#discussion_r2655424562
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_regexp/default.nix b/pkgs/development/ocaml-modules/ppx_regexp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    });
> +  };
> +  propagatedBuildInputs = [
> +    ppxlib
> +    re
> +  ];
> +  checkInputs = [ qcheck ];
> +  doCheck = true;

Tests are failing. This might be related to a recent update of `qcheck`.
