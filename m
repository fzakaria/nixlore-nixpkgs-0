From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sat, 16 May 2026 07:13:58 +0000
Message-ID: <520706.rc3252427793@nixpkgs.nixlore.dev>
In-Reply-To: <520706.patch.56614748bef9@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev> <520706.patch.56614748bef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#discussion_r3252427793
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix b/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix
> @@ -0,0 +1,135 @@
> [...]
> +}:
> +
> +postgresqlBuildExtension (finalAttrs: {
> +  pname = "pg_duckdb";
> +  version = "1.1.1";
> +  duckdbVersion = "1.4.3";
> +
> +  # pg_duckdb's build script requires submodules and .git folder

Is the thing about the `.git` folder correct? I don't see `leaveDotGit` set, so maybe it only requires the submodules?
