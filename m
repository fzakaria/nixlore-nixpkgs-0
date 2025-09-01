From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clickhouse: 25.7.5.34-stable -> 25.8.2.29-lts
Date: Mon, 01 Sep 2025 18:23:34 +0000
Message-ID: <439142.rc2314439952@nixpkgs.nixlore.dev>
In-Reply-To: <439142.rc2314060852@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev> <439142.rc2314060852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142#discussion_r2314439952
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
> @@ -1,6 +1,6 @@
>  import ./generic.nix {
> -  version = "25.7.5.34-stable";
> -  hash = "sha256-0+e2QPsn6EZ28j3HE2TYOpJBN9jSl19Ytbvj+124viw=";
> +  version = "25.8.1.5101-lts";

I think we should only bump this on `lts.nix`, saves some compiling time in Hydra and there'll be a new stable release in... a week anyway? 

The version comparison in `generic.nix` can be dropped too.
