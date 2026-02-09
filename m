From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_tracing: init at 0.1.3
Date: Mon, 09 Feb 2026 08:27:27 +0000
Message-ID: <488387.rc2781266365@nixpkgs.nixlore.dev>
In-Reply-To: <488387.patch.ea7983fa06b9@nixpkgs.nixlore.dev>
References: <488387@nixpkgs.nixlore.dev> <488387.patch.ea7983fa06b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488387#discussion_r2781266365
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_tracing.nix b/pkgs/servers/sql/postgresql/ext/pg_tracing.nix
> @@ -0,0 +1,30 @@
> [...]
> +  postgresql,
> +  postgresqlBuildExtension,
> +  curl,
> +}:
> +
> +postgresqlBuildExtension (finalAttrs: {
> +  pname = "pg_tracing";
> +  version = "0.1.13";

This version doesn't exist, but this does:


```suggestion
  version = "0.1.3";
```
