From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sat, 16 May 2026 07:21:13 +0000
Message-ID: <520706.rc3252435676@nixpkgs.nixlore.dev>
In-Reply-To: <520706.patch.56614748bef9@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev> <520706.patch.56614748bef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#discussion_r3252435676
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix b/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix
> @@ -0,0 +1,135 @@
> [...]
> +
> +  # Ensure cmake and ninja hooks are suppressed
> +  dontUseCmakeConfigure = true;
> +  dontUseNinjaBuild = true;
> +  dontUseNinjaInstall = true;
> +  dontUseNinjaCheck = true;
> +
> +  doCheck = false;

Disabling the tests is considered a "special packaging choice" according to the contribution guidelines and must be explained with a comment. Why are the tests disabled?
