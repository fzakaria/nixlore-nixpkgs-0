From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Sun, 28 Jun 2026 16:15:11 +0000
Message-ID: <520557.rc3488166457@nixpkgs.nixlore.dev>
In-Reply-To: <520557.patch.86c0b672fd11@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.patch.86c0b672fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3488166457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/cardwired.nix b/nixos/modules/services/hardware/cardwired.nix
> @@ -0,0 +1,56 @@
> [...]
> +      type = tomlFormat.type;
> +      default = {
> +        auto_apply_gpu_state = true;
> +        experimental_nvidia_block = false;
> +        battery_auto_switch = false;
> +      };
> +      description = ''
> +        Configuration for `cardwire.toml`

Canw we link some upstream doc explaining the options?
