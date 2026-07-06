From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Mon, 06 Jul 2026 00:03:45 +0000
Message-ID: <531455.rc3525875513@nixpkgs.nixlore.dev>
In-Reply-To: <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev> <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#discussion_r3525875513
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -6,118 +6,431 @@
> [...]
> +      type = types.bool;
>        default = false;
>        description = ''
> -        Enable Netbox.
> +        Whether to enable Netbox, a DCIM and IPAM source of truth.
> +
> +        This module requires setting up a reverse proxy and has native support
> +        for nginx. Additionally , the NetBox project has example configurations

```suggestion
        for nginx. Additionally, the NetBox project has example configurations
```
