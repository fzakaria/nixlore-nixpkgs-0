From: "mkleczek" <mkleczek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_tracing: init at 0.1.3
Date: Mon, 09 Feb 2026 11:24:40 +0000
Message-ID: <488387.rc2782097011@nixpkgs.nixlore.dev>
In-Reply-To: <488387.rc2781266365@nixpkgs.nixlore.dev>
References: <488387@nixpkgs.nixlore.dev> <488387.rc2781266365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488387#discussion_r2782097011
X-GitHub-Login: mkleczek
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

@wolfgangwalther ugh... I'm too old for this. Fixed.
Looks like I cannot edit PR title though.

BTW how come I built it successfully with `nix-build -A postgresqlPackages.pg_tracing`
