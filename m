From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresqlPackages.age: update per PostgreSQL major, init for 19
Date: Sat, 03 Oct 2026 11:00:42 +0000
Message-ID: <567634.rc4172880381@nixpkgs.nixlore.dev>
In-Reply-To: <567634.patch.52be4a5b70a4@nixpkgs.nixlore.dev>
References: <567634@nixpkgs.nixlore.dev> <567634.patch.52be4a5b70a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567634#discussion_r4172880381
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
> @@ -10,31 +10,48 @@
> [...]
> +    "16" = {
> +      version = "1.6.0-rc0";
> +      hash = "sha256-iukdi2c3CukGvjuTojybFFAZBlAw8GEfzFPr2qJuwTA=";
> +    };
> +    "15" = {
> +      version = "1.8.0-rc0";
> +      hash = "sha256-WSGsSBtGhgmmu9l30zsC4yJmuJq56AyVDeFxNqsnrvE=";
> +    };

This (PG 15 / 1.8.0) seems to be a pre-release, I suppose we should not update to it, yet:

https://github.com/apache/age/releases#release-PG15/v1.8.0-rc0
