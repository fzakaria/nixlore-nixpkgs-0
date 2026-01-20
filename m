From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/homepage-dashboard: Allow multiple environmentFiles
Date: Tue, 20 Jan 2026 06:36:55 +0000
Message-ID: <471565.rc2706957581@nixpkgs.nixlore.dev>
In-Reply-To: <471565.rc2706841635@nixpkgs.nixlore.dev>
References: <471565@nixpkgs.nixlore.dev> <471565.rc2706841635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471565#discussion_r2706957581
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -300,8 +308,6 @@ in
>        '';
>      };
>  
> -    networking.firewall = lib.mkIf cfg.openFirewall {
> -      allowedTCPPorts = [ cfg.listenPort ];
> -    };
> +    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.listenPort ]; };

No, I had the `-s` option enabled on `nixfmt`, which makes it more opinionated
