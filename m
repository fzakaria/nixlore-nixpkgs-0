From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:53:00 +0000
Message-ID: <564752.rc4175259764@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175259764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
> @@ -1,10 +1,15 @@
> [...]
>    name = "nordvpn";
>    meta.maintainers = [ ];
>    nodes =
>      let
>        commonConfig = user: {
> +        # use the nftables-based firewall backend so `verify_trusted_interfaces`
> +        # can inspect a native nftables ruleset (the default backend is
> +        # iptables-nft, whose rules don't carry the "trusted interfaces" comment)

```suggestion
        # can inspect a native nftables ruleset
```
