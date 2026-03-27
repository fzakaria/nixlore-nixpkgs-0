From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {riseup,calyx}-vpn: migrate to by-name
Date: Fri, 27 Mar 2026 09:58:26 +0000
Message-ID: <503064.rc3000052215@nixpkgs.nixlore.dev>
In-Reply-To: <503064@nixpkgs.nixlore.dev>
References: <503064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503064#discussion_r3000052215
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitmask-vpn/package.nix b/pkgs/by-name/bi/bitmask-vpn/package.nix
> @@ -5,22 +5,16 @@
> [...]
>    procps,
> -  qtbase,
> -  qtdeclarative,
> -  qtsvg,
> -  qttools,
> -  qtwayland,
> +  qt6Packages,
>    provider ? "riseup",

Should this be `bitmask` now? Otherwise `bitmask-vpn` and `riseup-vpn` are basically just aliases, right?
