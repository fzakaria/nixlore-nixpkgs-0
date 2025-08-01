From: "sdubey-ks" <sdubey-ks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] keepercommander: init at 17.1.3
Date: Fri, 01 Aug 2025 11:54:06 +0000
Message-ID: <429556.rc2247790342@nixpkgs.nixlore.dev>
In-Reply-To: <429556.rc2242000476@nixpkgs.nixlore.dev>
References: <429556@nixpkgs.nixlore.dev> <429556.rc2242000476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429556#discussion_r2247790342
X-GitHub-Login: sdubey-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioice/default.nix b/pkgs/development/python-modules/aioice/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    netifaces
> +    ifaddr
> +  ];
> +
> +  pythonImportsCheck = [ "aioice" ];
> +
> +  meta = {
> +    description = "An ICE (Interactive Connectivity Establishment) library for asyncio";

Done
