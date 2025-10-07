From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Tue, 07 Oct 2025 11:25:38 +0000
Message-ID: <425872.rc2410300823@nixpkgs.nixlore.dev>
In-Reply-To: <425872.rc2408924819@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.rc2408924819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2410300823
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,330 @@
> [...]
> +      enable = true;
> +      virtualHosts.${cfg.nginx.virtualHost} = {
> +        listen = [
> +          {
> +            addr = cfg.host;
> +            port = cfg.port;
> +          }
> +        ];

Yes, please see what works and then I will incorporate it into the module
