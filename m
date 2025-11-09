From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Sun, 09 Nov 2025 19:52:25 +0000
Message-ID: <460095.rc2508291225@nixpkgs.nixlore.dev>
In-Reply-To: <460095.patch.f7ad5137b7dc@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev> <460095.patch.f7ad5137b7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095#discussion_r2508291225
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
> @@ -0,0 +1,46 @@
> +{
> +  buildPgrxExtension,
> +  cargo-pgrx_0_15_0,
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +  postgresql,
> +  stdenv,

nit:

I believe `stdenv` is unused.
