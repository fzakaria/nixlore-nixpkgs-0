From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 31 Oct 2026 16:21:22 +0000
Message-ID: <524420.rc4432400804@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4419494603@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4419494603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4432400804
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,349 @@
> [...]
> +            servers = [ { url = "http://127.0.0.1:${toString cfg.port}"; } ];
> +          };
> +        };
> +      };
> +    };
> +
> +    systemd = {
> +      services = {

I'm also not very familiar with hardening, I think this would also be worth a follow-up
