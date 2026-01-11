From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Sun, 11 Jan 2026 17:45:33 +0000
Message-ID: <477892.rc2679967710@nixpkgs.nixlore.dev>
In-Reply-To: <477892.rc2671560324@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev> <477892.rc2671560324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#discussion_r2679967710
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
> @@ -0,0 +1,107 @@
> [...]
> +  # https://github.com/paradedb/paradedb/tree/v0.21.0/pg_search
> +  cargoPgrxFlags = [
> +    "--package"
> +    "pg_search"
> +  ];
> +
> +  # tests don't pass on darwin and not yet tried on Linux
> +  doCheck = false;

> Will monitor the results on Linux.

To actually have ofborg build the package, you will need to prefix the commit message properly. It has `pg_search: ...` right now, but it needs to have the attrpath, so `postgresqlPackages.pg_search: ...` (similar to the PR title) - that's what ofborg operates on.
