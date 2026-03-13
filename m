From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: drop
Date: Fri, 13 Mar 2026 17:17:37 +0000
Message-ID: <499611.rc2932671406@nixpkgs.nixlore.dev>
In-Reply-To: <499611.patch.7260bc138f17@nixpkgs.nixlore.dev>
References: <499611@nixpkgs.nixlore.dev> <499611.patch.7260bc138f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499611#discussion_r2932671406
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix
> @@ -1,119 +0,0 @@
> [...]
> -  postgresql,
> -  postgresqlTestExtension,
> -  replaceVars,
> -}:
> -
> -buildPgrxExtension (finalAttrs: {
> -  inherit postgresql;
> -  cargo-pgrx = cargo-pgrx_0_12_0_alpha_1;

I believe this was the last user of `cargo-pgrx_0_12_0_alpha_1`, so we should be able to drop that as well.
