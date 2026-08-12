From: "luytan" <luytan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Wed, 12 Aug 2026 10:59:40 +0000
Message-ID: <520557.rc3765773597@nixpkgs.nixlore.dev>
In-Reply-To: <520557.rc3762341318@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.rc3762341318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3765773597
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/cardwired.nix b/nixos/modules/services/hardware/cardwired.nix
> @@ -0,0 +1,88 @@
> [...]
> +      type = tomlFormat.type;
> +      default = {
> +        auto_apply_gpu_state = true;
> +        experimental_nvidia_block = false;
> +        battery_auto_switch = false;
> +        battery_auto_switch_mode = "hybrid";
> +        external_display_auto_switch = false;
> +      };

i changed to a  submodule with mkOption
