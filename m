From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 23 Jul 2026 20:48:55 +0000
Message-ID: <527821.rc3641299391@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3639786716@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3639786716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3641299391
X-GitHub-Login: imnotpoz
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

this was done after @SuperSandro2000's review: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3435445211
