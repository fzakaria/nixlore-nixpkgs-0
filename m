From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 19 Aug 2026 08:26:08 +0000
Message-ID: <456521.rc3811307340@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc3805828491@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc3805828491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3811307340
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pterodactyl-panel.nix b/nixos/modules/services/web-apps/pterodactyl-panel.nix
> @@ -0,0 +1,748 @@
> [...]
> +          "${cfg.dataDir}/storage/framework"
> +          "${cfg.dataDir}/storage/framework/cache"
> +          "${cfg.dataDir}/storage/framework/sessions"
> +          "${cfg.dataDir}/storage/framework/views"
> +          "${cfg.dataDir}/storage/logs"
> +          "${cfg.dataDir}/bootstrap"
> +          "${cfg.dataDir}/bootstrap/cache"
> +        ]

If you could add a comment that'd be useful for future reviewers or fly-by maintainers
