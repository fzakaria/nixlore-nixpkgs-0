From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: update osgeo git url
Date: Wed, 14 Jan 2026 07:48:19 +0000
Message-ID: <479676.rc2689345644@nixpkgs.nixlore.dev>
In-Reply-To: <479676.rc2686433007@nixpkgs.nixlore.dev>
References: <479676@nixpkgs.nixlore.dev> <479676.rc2686433007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479676#discussion_r2689345644
X-GitHub-Login: imincik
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

Not sure, I noticed this as well .
