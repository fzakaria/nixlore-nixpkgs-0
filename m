From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Tue, 24 Nov 2026 17:29:59 +0000
Message-ID: <484748.rc4683964593@nixpkgs.nixlore.dev>
In-Reply-To: <484748@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748#discussion_r4683964593
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/to-ml/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/to-ml/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +mkGendarmeEncoder {
> +  propagatedBuildInputs = [
> +    ppx_marshal_ext
> +    toml
> +  ];
> +
> +  meta.description = "Marshal OCaml data structures to TOML using toml";
> +}

Is this same as pkgs/development/ocaml-modules/gendarme/encoders/toml/default.nix
