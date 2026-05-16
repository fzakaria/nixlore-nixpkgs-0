From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sat, 16 May 2026 07:20:28 +0000
Message-ID: <520706.rc3252434584@nixpkgs.nixlore.dev>
In-Reply-To: <520706.patch.56614748bef9@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev> <520706.patch.56614748bef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#discussion_r3252434584
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix b/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix
> @@ -0,0 +1,135 @@
> [...]
> +  meta = {
> +    description = "DuckDB-powered Postgres extension for high-performance analytics";
> +    homepage = "https://github.com/duckdb/pg_duckdb";
> +    changelog = "https://github.com/duckdb/pg_duckdb/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ skonotopov ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +    broken = lib.versionOlder postgresql.version "14" && lib.versionAtLeast postgresql.version "19";

None of these versions are in Nixpkgs, so let's remove that.


```suggestion
```
