From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbt-duckdb: init at 1.9.6
Date: Sun, 02 Nov 2025 07:58:45 +0000
Message-ID: <457151.rc2484316445@nixpkgs.nixlore.dev>
In-Reply-To: <457151.patch.58e658451af4@nixpkgs.nixlore.dev>
References: <457151@nixpkgs.nixlore.dev> <457151.patch.58e658451af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457151#discussion_r2484316445
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbt-duckdb/package.nix b/pkgs/by-name/db/dbt-duckdb/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "dbt_duckdb"
> +  ];
> +
> +  meta = {
> +    description = "Dbt (http://getdbt.com) adapter for DuckDB (http://duckdb.org";

forgot to close parens
```suggestion
    description = "Dbt (http://getdbt.com) adapter for DuckDB (http://duckdb.org)";
```
