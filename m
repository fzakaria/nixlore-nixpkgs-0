From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_background: init at 1.5
Date: Tue, 23 Dec 2025 19:22:02 +0000
Message-ID: <473630.rc2644078724@nixpkgs.nixlore.dev>
In-Reply-To: <473630.patch.fc99816dc69a@nixpkgs.nixlore.dev>
References: <473630@nixpkgs.nixlore.dev> <473630.patch.fc99816dc69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473630#discussion_r2644078724
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_background.nix b/pkgs/servers/sql/postgresql/ext/pg_background.nix
> @@ -0,0 +1,26 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-9fW5wHdo9r5fLwU8zN2EEVSWxa+7q2qMjPpMo6iCavg=";
> +  };
> +
> +  meta = {
> +    description = "PRun PostgreSQL Commands in Background Workers";
> +    homepage = "https://github.com/vibhorkum/pg_background";
> +    maintainers = with lib.maintainers; [ wolfgangwalther ];

You'll have to add yourself as a maintainer to the maintainers list in a first commit (same PR, before the pg_background commit) and then add yourself here.

See https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer
