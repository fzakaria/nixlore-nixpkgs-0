From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 16:35:55 +0000
Message-ID: <456521.rc3806053238@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc3805960369@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc3805960369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3806053238
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pterodactyl-wings.nix b/nixos/modules/services/misc/pterodactyl-wings.nix
> @@ -0,0 +1,427 @@
> [...]
> +          group = cfg.group;
> +          mode = "0755";
> +        };
> +        "${cfg.tmpDir}".d = {
> +          user = cfg.user;
> +          group = cfg.group;
> +          mode = "0755";
> +        };

But is it actually necessary to create all these paths?

Also `StateDirectory` and `RuntimeDirectory` etc should make the root ones.
