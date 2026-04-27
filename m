From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Mon, 27 Apr 2026 18:17:57 +0000
Message-ID: <497516.rc3149346149@nixpkgs.nixlore.dev>
In-Reply-To: <497516.rc3127132271@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.rc3127132271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r3149346149
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/logitech.nix b/nixos/modules/hardware/logitech.nix
> @@ -56,20 +56,11 @@ in
> [...]
>    };
>  
>    config = lib.mkIf (cfg.wireless.enable || cfg.lcd.enable) {
> -    environment.systemPackages =
> -      [ ]
> -      ++ lib.optional cfg.wireless.enable pkgs.ltunify
> -      ++ lib.optional cfg.wireless.enableGraphical pkgs.solaar;
> +    environment.systemPackages = [ ] ++ lib.optional cfg.wireless.enable pkgs.ltunify;

done :+1:
