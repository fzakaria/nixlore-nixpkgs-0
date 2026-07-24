From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Fri, 24 Jul 2026 14:10:09 +0000
Message-ID: <521006.rc3645906649@nixpkgs.nixlore.dev>
In-Reply-To: <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3645906649
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/netplan.nix b/nixos/tests/netplan.nix
> @@ -0,0 +1,142 @@
> [...]
> +  name = "netplan";
> +  meta.maintainers = with lib.maintainers; [
> +    mkg20001
> +  ];
> +
> +  nodes = {
> +    networkd =
> +      { config, ... }:

```suggestion
```
unused
