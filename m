From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clickhouse: 25.7.5.34-stable -> 25.8.2.29-lts
Date: Tue, 02 Sep 2025 16:45:17 +0000
Message-ID: <439142.rc2316642053@nixpkgs.nixlore.dev>
In-Reply-To: <439142.rc2314060852@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev> <439142.rc2314060852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142#discussion_r2316642053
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

> Updating LTS users to latest version first does not make any sense to me

_Normally_, I would agree - but this isn't going to be used by any end-users until two months time (and I hope noone is using `unstable` for their production ClickHouse server).

I think it's also the difference in `pname` - I just built this locally and when I copy the version and hash to `lts.nix` - Nix wants to rebuild the entire thing again (which is probably what Hydra is also going to do).
