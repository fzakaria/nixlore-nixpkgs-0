From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_graphql: 1.5.12-unstable-2025-09-01 -> 1.5.12
Date: Sat, 07 Feb 2026 11:48:50 +0000
Message-ID: <486747.rc2777455613@nixpkgs.nixlore.dev>
In-Reply-To: <486747.patch.b0dfd4100916@nixpkgs.nixlore.dev>
References: <486747@nixpkgs.nixlore.dev> <486747.patch.b0dfd4100916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486747#discussion_r2777455613
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_graphql.nix b/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
> @@ -11,18 +11,16 @@ buildPgrxExtension (finalAttrs: {
>    cargo-pgrx = cargo-pgrx_0_16_0;

We probably need to update cargo pgrx to 0.16.1 here to make it build for PG18, see https://github.com/supabase/pg_graphql/blob/fe427385948016530943abe81897ed06c74ee3d9/Cargo.toml#L23.
