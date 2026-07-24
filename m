From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Fri, 24 Jul 2026 14:10:22 +0000
Message-ID: <521006.rc3645908152@nixpkgs.nixlore.dev>
In-Reply-To: <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3645908152
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/netplan.nix b/nixos/tests/netplan.nix
> @@ -0,0 +1,142 @@
> [...]
> +        networking.netplan.enable = true;
> +        networking.netplan.configFiles = {
> +          ${fixtures.static.cfgs.networkd.filename} = builtins.readFile fixtures.static.cfgs.networkd.src;
> +        };
> +        virtualisation.cores = 4;
> +      };
> +    networkmanager =
> +      { config, ... }:

```suggestion
```
unused
