From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Tue, 24 Nov 2026 17:34:49 +0000
Message-ID: <484748.rc4684023792@nixpkgs.nixlore.dev>
In-Reply-To: <484748.rc4683971118@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev> <484748.rc4683971118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748#discussion_r4684023792
X-GitHub-Login: eljamm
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

See https://github.com/NixOS/nixpkgs/pull/484748#discussion_r4684010530
