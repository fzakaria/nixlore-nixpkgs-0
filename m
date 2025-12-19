From: "PadowYT2" <PadowYT2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Fri, 19 Dec 2025 15:02:56 +0000
Message-ID: <456521.rc2635377490@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc2635350438@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc2635350438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r2635377490
X-GitHub-Login: PadowYT2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pterodactyl-panel.nix b/nixos/modules/services/web-apps/pterodactyl-panel.nix
> @@ -0,0 +1,674 @@
> [...]
> +            dom
> +            gd
> +            mbstring
> +            mysqli
> +            opcache
> +            pdo
> +            pdo_mysql
> +            rediszip

Thanks for pointing that out. Looks like I somehow copied it incorrectly without checking again from the Pterodactyl installation guide. I wonder how it never errored out
