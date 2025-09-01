From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clickhouse: 25.7.5.34-stable -> 25.8.2.29-lts
Date: Mon, 01 Sep 2025 14:06:39 +0000
Message-ID: <439142.rc2314060852@nixpkgs.nixlore.dev>
In-Reply-To: <439142.patch.92d7b1477e6e@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev> <439142.patch.92d7b1477e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142#discussion_r2314060852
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

Updating to `25.8-lts` here, because there is no `25.8-stable`, and switching both stable and LTS packages to latest version feels unreasonable.
