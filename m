From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Thu, 26 Feb 2026 12:31:35 +0000
Message-ID: <493244.rc2858764931@nixpkgs.nixlore.dev>
In-Reply-To: <493244.patch.40b42e9f70f8@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev> <493244.patch.40b42e9f70f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#discussion_r2858764931
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
> @@ -436,6 +436,82 @@ let
> [...]
> +        with subtest("Test ipvlan creates routable ips"):
> +            client.wait_until_succeeds("ping -c 1 192.168.1.1")
> +            client.wait_until_succeeds("ping -c 1 192.168.1.2")
> +            client.wait_until_succeeds("ping -c 1 192.168.1.3")
> +
> +            router.wait_until_succeeds("ping -c 1 192.168.1.1")
> +            router.wait_until_succeeds("ping -c 1 192.168.1.2")
> +            router.wait_until_succeeds("ping -c 1 192.168.1.3")

```suggestion
```
