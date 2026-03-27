From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {riseup,calyx}-vpn: migrate to by-name
Date: Fri, 27 Mar 2026 16:45:23 +0000
Message-ID: <503064.rc3002056099@nixpkgs.nixlore.dev>
In-Reply-To: <503064.rc3000052215@nixpkgs.nixlore.dev>
References: <503064@nixpkgs.nixlore.dev> <503064.rc3000052215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503064#discussion_r3002056099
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

Yeah, we can have just riseup-vpn then, with a configurable provider, and have calyx override that package to change the provider. WDYT?
