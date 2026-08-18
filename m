From: "PadowYT2" <PadowYT2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 17:14:35 +0000
Message-ID: <456521.rc3806305596@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc3805828491@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc3805828491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3806305596
X-GitHub-Login: PadowYT2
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

That is the case with Laravel, due to it not auto-generating the folders
