From: "danielpza" <danielpza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add openFirewall option
Date: Tue, 17 Mar 2026 03:02:26 +0000
Message-ID: <500388.rc2944092138@nixpkgs.nixlore.dev>
In-Reply-To: <500388.rc2943009733@nixpkgs.nixlore.dev>
References: <500388@nixpkgs.nixlore.dev> <500388.rc2943009733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500388#discussion_r2944092138
X-GitHub-Login: danielpza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -392,6 +400,8 @@ in
>          isSystemUser = true;
>        };
>      };
> +
> +    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.settings.server.port ]; };

Works as expected, thank you for the suggestion

https://github.com/user-attachments/assets/20b22c93-37c1-4b41-977f-c9e16ea62c42
