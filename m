From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: allow hard-coding container veth MAC address & add IPv6 SLAAC test case
Date: Tue, 18 Nov 2025 22:41:04 +0000
Message-ID: <462775.rc2539847393@nixpkgs.nixlore.dev>
In-Reply-To: <462775.rc2537946206@nixpkgs.nixlore.dev>
References: <462775@nixpkgs.nixlore.dev> <462775.rc2537946206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462775#discussion_r2539847393
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -487,6 +494,18 @@ let
>        '';
>      };
>  
> +    macAddress = mkOption {
> +      type = types.nullOr types.str;

It'd be nice, however I don't see a type for IPv4/IPv6.
Also there's a single other option (that I could find) for a MAC address, I guess it's not called for now?
