From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:58:45 +0000
Message-ID: <564752.rc4175279554@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175279554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.md b/nixos/modules/services/networking/nordvpn.md
> @@ -61,5 +61,19 @@ Additionally, if you prefer to use the friendly GUI,
>  nordvpn-gui
>  ```
>  
> -**Disclaimer:** NixOS currently does not support meshnet.
> -Contributions welcome!
> +Meshnet and fileshare are supported. `nordlynx` is added to the firewall's
> +`trustedInterfaces`, and `/etc/hosts` is never written to (nordvpnd runs
> +with `--hosts-readonly`):

```suggestion
Meshnet and fileshare are supported:
```
