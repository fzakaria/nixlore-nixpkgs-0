From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Mon, 23 Feb 2026 15:06:13 +0000
Message-ID: <493244.rc2841370621@nixpkgs.nixlore.dev>
In-Reply-To: <493244.patch.40b42e9f70f8@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev> <493244.patch.40b42e9f70f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#discussion_r2841370621
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1069,6 +1069,54 @@ in
> [...]
> +            interface = "enp2s0";
> +            mode = "l2";
> +            flags = "vepa";
> +          };
> +        }
> +      '';
> +      description = ''
> +        This option allows you to define macvlan interfaces which should

```suggestion
        This option allows you to define IPVLAN interfaces which should
```
