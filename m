From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 29 Oct 2025 02:20:39 +0000
Message-ID: <456521.rc2471553994@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.33fdacd46232@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.33fdacd46232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r2471553994
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pterodactyl-wings.nix b/nixos/modules/services/misc/pterodactyl-wings.nix
> @@ -0,0 +1,375 @@
> +{

These need to be registered in `module-list.nix`
