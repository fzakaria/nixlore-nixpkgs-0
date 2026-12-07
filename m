From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.tds_fdw: 2.0.5-unstable-2026-07-21 -> 2.0.6
Date: Mon, 07 Dec 2026 17:50:02 +0000
Message-ID: <598717.rc4829605259@nixpkgs.nixlore.dev>
In-Reply-To: <598717.rc4824976825@nixpkgs.nixlore.dev>
References: <598717@nixpkgs.nixlore.dev> <598717.rc4824976825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598717#discussion_r4829605259
X-GitHub-Login: wolfgangwalther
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

Yeah, that was https://github.com/NixOS/nixpkgs/pull/590556/changes/909003da5e51672201ac3fca6fb4f747c155f414. I should have added a code comment, or even better just fetched the patch to apply the relevant changes instead. That would have kept the update path correct and failed the build in an obvious way for feedback.

Will push the relevant change in a minute.
