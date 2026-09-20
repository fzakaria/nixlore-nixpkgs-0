From: "OlivierNicole" <OlivierNicole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.linol: fix compatibility with yojson 3.0.0
Date: Sun, 20 Sep 2026 17:44:14 +0000
Message-ID: <535238.rc4057609844@nixpkgs.nixlore.dev>
In-Reply-To: <535238.patch.b2552e5ca07d@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev> <535238.patch.b2552e5ca07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238#discussion_r4057609844
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
> @@ -4,6 +4,7 @@
>    cppo,
>    stdlib-shims,
>    ppx_yojson_conv_lib,
> +  yojson_2,

Aren’t we reintroducing the incompatible dependency that I was trying to remove?
