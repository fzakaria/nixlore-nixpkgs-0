From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Tue, 24 Nov 2026 17:30:32 +0000
Message-ID: <484748.rc4683971118@nixpkgs.nixlore.dev>
In-Reply-To: <484748@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748#discussion_r4683971118
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/otoml/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/otoml/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +mkGendarmeEncoder {
> +  propagatedBuildInputs = [
> +    otoml
> +    ppx_marshal_ext
> +  ];
> +
> +  meta.description = "Marshal OCaml data structures to TOML using OTOML";
> +}

This is not exposed anywhere?
