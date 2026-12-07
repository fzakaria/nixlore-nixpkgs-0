From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.tds_fdw: 2.0.5-unstable-2026-07-21 -> 2.0.6
Date: Mon, 07 Dec 2026 12:00:30 +0000
Message-ID: <598717.rc4824976825@nixpkgs.nixlore.dev>
In-Reply-To: <598717.patch.3db4c4fef666@nixpkgs.nixlore.dev>
References: <598717@nixpkgs.nixlore.dev> <598717.patch.3db4c4fef666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598717#discussion_r4824976825
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
> @@ -8,15 +8,15 @@
>  
>  postgresqlBuildExtension (finalAttrs: {
>    pname = "tds_fdw";
> -  version = "2.0.5-unstable-2026-07-21";
> +  version = "2.0.6-unstable-2026-12-04";

Why is this being done rather than using the tag?
Awaiting input from maintainer @steve-chavez
