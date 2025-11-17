From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma: add mobile
Date: Mon, 17 Nov 2025 14:30:07 +0000
Message-ID: <459790.rc2534304111@nixpkgs.nixlore.dev>
In-Reply-To: <459790.patch.b4e2cfb57cbd@nixpkgs.nixlore.dev>
References: <459790@nixpkgs.nixlore.dev> <459790.patch.b4e2cfb57cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459790#discussion_r2534304111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -67,327 +126,442 @@ in
> [...]
> +          assertion = config.networking.networkmanager.enable;
> +          message = "Plasma Mobile requires NetworkManager.";
> +        }
> +        {
> +          # The user interface breaks without bluetooth
> +          assertion = config.hardware.bluetooth.enable;
> +          message = "Plasma Mobile requires Bluetooth.";
> +        }

```suggestion
```
Someone would need to use mkForce to turn this off and then they are more or less on their own.
