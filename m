From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Tue, 10 Mar 2026 15:46:45 +0000
Message-ID: <498543.rc2912715763@nixpkgs.nixlore.dev>
In-Reply-To: <498543.rc2912679244@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev> <498543.rc2912679244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#discussion_r2912715763
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -199,9 +214,19 @@ in
> [...]
> +      let
> +        crate-version = "0.21.0"; # check https://crates.io/search?q=radicle
> +      in lib.mkOption {
>          description = ''
> -          See <https://app.radicle.xyz/nodes/seed.radicle.garden/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/tree/radicle/src/node/config.rs#L275>
> +          Settings with the same structure used in radicle's `config.json`.
> +
> +          Fro the overall configuration options, see <https://docs.rs/radicle/${crate-version}/radicle/profile/config/struct.Config.html>.

Also you should configure your editor to autoformat your .nix files with `nixfmt` when writing them (eg. for `nvim`: with https://github.com/stevearc/conform.nvim setting `format_on_save` and `formatters_by_ft = { nix = { "nixfmt" }, }`)
Otherwise you'll need to manually call `nixfmt` on your edited files.
