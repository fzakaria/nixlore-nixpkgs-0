From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.narwhals: 2.6.0 -> 2.9.0, python313Packages.sqlframe: 3.38.2 -> 3.43.7, python313Packages.sqlglot: 27.6.0 -> 27.28.1
Date: Sat, 25 Oct 2025 22:41:52 +0000
Message-ID: <455516.rc2463112884@nixpkgs.nixlore.dev>
In-Reply-To: <455516.patch.868fc39bdd45@nixpkgs.nixlore.dev>
References: <455516@nixpkgs.nixlore.dev> <455516.patch.868fc39bdd45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455516#discussion_r2463112884
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlframe/default.nix b/pkgs/development/python-modules/sqlframe/default.nix
> @@ -7,60 +7,82 @@
> [...]
> +  more-itertools,
> +  openai,
> +  pandas,
>    prettytable,
> +  psycopg2,
> +  pyspark,
>    sqlglot,
>    typing-extensions,

```suggestion
  prettytable,
  sqlglot,
  typing-extensions,
  
  # optional-dependencies
  databricks-sql-connector,
  duckdb,
  google-cloud-bigquery-storage,
  google-cloud-bigquery,
  more-itertools,
  openai,
  pandas,
  psycopg2,
  pyspark,
```
nit
