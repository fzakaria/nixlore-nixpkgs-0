From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Sun, 09 Nov 2025 20:10:22 +0000
Message-ID: <460095.rc2508299733@nixpkgs.nixlore.dev>
In-Reply-To: <460095.rc2508291225@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev> <460095.rc2508291225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095#discussion_r2508299733
X-GitHub-Login: lucperkins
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

Ah yes, left over from something I was trying. Fixed.
