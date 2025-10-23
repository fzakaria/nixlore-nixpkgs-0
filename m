From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pointcloud: init at 1.2.5
Date: Thu, 23 Oct 2025 17:27:44 +0000
Message-ID: <454969.rc2456278246@nixpkgs.nixlore.dev>
In-Reply-To: <454969.rc2456240721@nixpkgs.nixlore.dev>
References: <454969@nixpkgs.nixlore.dev> <454969.rc2456240721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454969#discussion_r2456278246
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pointcloud.nix b/pkgs/servers/sql/postgresql/ext/pointcloud.nix
> @@ -0,0 +1,165 @@
> [...]
> +          query = "pc_version()";
> +          expected = "'${lib.versions.major finalAttrs.version}.${lib.versions.minor finalAttrs.version}.${lib.versions.patch finalAttrs.version}'";
> +          description = "pc_version() returns correct values.";
> +        }
> +        {
> +          query = "pc_postgis_version()";
> +          expected = "'${lib.versions.major finalAttrs.version}.${lib.versions.minor finalAttrs.version}.${lib.versions.patch finalAttrs.version}'";
> +          description = "pc_version() returns correct values.";

Actually I test both, both exists (and aren't returning the same thing, strictly speaking)
