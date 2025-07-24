From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] automatic-ripping-machine: init at 2.17.4
Date: Thu, 24 Jul 2025 04:55:58 +0000
Message-ID: <427952.rc2227338448@nixpkgs.nixlore.dev>
In-Reply-To: <427952.patch.2c1c7419c04f@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev> <427952.patch.2c1c7419c04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952#discussion_r2227338448
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/automatic-ripping-machine.nix b/nixos/modules/services/misc/automatic-ripping-machine.nix
> @@ -0,0 +1,135 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to enable the Automatic Ripping Machine (ARM) service.
> +        When enabled, a service will run to monitor optical drives and a web UI 
> +        will be available for interaction.
> +      '';
> +    };

```suggestion
    enable = mkEnableOption ''
        the Automatic Ripping Machine (ARM) service.
        When enabled, a service will run to monitor optical drives and a web UI 
        will be available for interaction
      '';
```
There's a shortcut
