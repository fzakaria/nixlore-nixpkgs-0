From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Tue, 01 Sep 2026 00:13:09 +0000
Message-ID: <556079.rc3899594277@nixpkgs.nixlore.dev>
In-Reply-To: <556079.rc3899061556@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev> <556079.rc3899061556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3899594277
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nodebb.nix b/nixos/modules/services/web-apps/nodebb.nix
> @@ -0,0 +1,392 @@
> [...]
> +          nodebb = {
> +            inherit (cfg) group;
> +            isSystemUser = true;
> +          };
> +        };
> +      };
> +
> +      networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.settings.port;

I think this is customer preference
