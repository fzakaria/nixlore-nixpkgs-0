From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] keepercommander: init at 17.1.3
Date: Wed, 30 Jul 2025 09:03:54 +0000
Message-ID: <429556.rc2242000476@nixpkgs.nixlore.dev>
In-Reply-To: <429556.patch.0ab4aa45576d@nixpkgs.nixlore.dev>
References: <429556@nixpkgs.nixlore.dev> <429556.patch.0ab4aa45576d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429556#discussion_r2242000476
X-GitHub-Login: faukah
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

```suggestion
    description = "ICE (Interactive Connectivity Establishment) library for asyncio";
```
