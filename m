From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clickhouse: 25.7.5.34-stable -> 25.8.2.29-lts
Date: Fri, 05 Sep 2025 09:10:02 +0000
Message-ID: <439142.rc2324544798@nixpkgs.nixlore.dev>
In-Reply-To: <439142.rc2314060852@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev> <439142.rc2314060852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142#discussion_r2324544798
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
> @@ -1,6 +1,6 @@
>  import ./generic.nix {
> -  version = "25.7.5.34-stable";
> -  hash = "sha256-0+e2QPsn6EZ28j3HE2TYOpJBN9jSl19Ytbvj+124viw=";
> +  version = "25.8.1.5101-lts";

I propose using either `-stable` or `-lts` for `clickhouse` package, and `-lts` only for `clickhouse-lts`. This way, `clickhouse` package will always point to the latest build, and LTS will be on its own.
