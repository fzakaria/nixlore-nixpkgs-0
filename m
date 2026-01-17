From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox-menu: migrate to pkgs/by-name
Date: Sat, 17 Jan 2026 17:13:48 +0000
Message-ID: <481086.rc2701289014@nixpkgs.nixlore.dev>
In-Reply-To: <481086.rc2701280305@nixpkgs.nixlore.dev>
References: <481086@nixpkgs.nixlore.dev> <481086.rc2701280305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481086#discussion_r2701289014
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbox-menu/package.nix b/pkgs/by-name/op/openbox-menu/package.nix
> @@ -1,20 +1,20 @@
> [...]
>    pname = "openbox-menu";
>    version = "0.8.0";
>  
>    src = fetchurl {
> -    url = "https://bitbucket.org/fabriceT/openbox-menu/downloads/${pname}-${version}.tar.bz2";
> -    sha256 = "1hi4b6mq97y6ajq4hhsikbkk23aha7ikaahm92djw48mgj2f1w8l";
> +    url = "https://bitbucket.org/fabriceT/openbox-menu/downloads/openbox-menu-${finalAttrs.version}.tar.bz2";
> +    hash = "sha256-FPHghHwVES6bSBUqNeNRUA0x55pRQ0iwVMafhKtZJMI=";

hash is converted to modern SRI hash, same output path with `nix-build -A openbox-menu` and `nix-build -A openbox-menu --check`
