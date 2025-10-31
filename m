From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbt-duckdb: init at 1.9.6
Date: Fri, 31 Oct 2025 04:41:00 +0000
Message-ID: <457151.rc2480147233@nixpkgs.nixlore.dev>
In-Reply-To: <457151.patch.58e658451af4@nixpkgs.nixlore.dev>
References: <457151@nixpkgs.nixlore.dev> <457151.patch.58e658451af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457151#discussion_r2480147233
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbt-duckdb/package.nix b/pkgs/by-name/db/dbt-duckdb/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Dbt (http://getdbt.com) adapter for DuckDB (http://duckdb.org";
> +    homepage = "https://github.com/duckdb/dbt-duckdb";
> +    changelog = "https://github.com/duckdb/dbt-duckdb/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ];

if you added your entry, put it here
