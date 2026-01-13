From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: update osgeo git url
Date: Tue, 13 Jan 2026 13:27:24 +0000
Message-ID: <479676.rc2686433007@nixpkgs.nixlore.dev>
In-Reply-To: <479676.patch.de34c567d91b@nixpkgs.nixlore.dev>
References: <479676@nixpkgs.nixlore.dev> <479676.patch.de34c567d91b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479676#discussion_r2686433007
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -168,7 +168,7 @@ postgresqlBuildExtension (finalAttrs: {
>    meta = {
>      description = "Geographic Objects for PostgreSQL";
>      homepage = "https://postgis.net/";
> -    changelog = "https://git.osgeo.org/gitea/postgis/postgis/raw/tag/${finalAttrs.version}/NEWS";
> +    changelog = "https://git.osgeo.org/postgis/postgis/raw/tag/${finalAttrs.version}/NEWS";

Why is the source for postgis pulled from github, but the changelog points at git.osgeo.org?
