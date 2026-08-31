From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Mon, 31 Aug 2026 11:55:55 +0000
Message-ID: <527821.rc3894193497@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3639786716@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3639786716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3894193497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
> @@ -0,0 +1,212 @@
> [...]
> +      '';
> +    };
> +
> +    enableFirewall = mkEnableOption ''
> +      the nftables-based firewall.
> +      Overwrites {option}`services.iocaine.settings.firewall.enable`
> +    '';
> +

We can also move this to a freeform submodule and write it int there explicitly. Just the silent false default seemed to be a bit magic to me.
