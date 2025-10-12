From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql{16,17}Packages.age: 1.5.0-rc0 -> 1.6.0-rc0
Date: Sun, 12 Oct 2025 20:47:07 +0000
Message-ID: <451417.rc2424890452@nixpkgs.nixlore.dev>
In-Reply-To: <451417.patch.01238f33ac76@nixpkgs.nixlore.dev>
References: <451417@nixpkgs.nixlore.dev> <451417.patch.01238f33ac76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451417#discussion_r2424890452
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
> @@ -26,9 +26,7 @@ postgresqlBuildExtension (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "apache";
>      repo = "age";
> -    tag = "PG${lib.versions.major postgresql.version}/v${
> -      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
> -    }";

Odd... I wonder whether upstream has changed all their tags? Confusing...
