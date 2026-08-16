From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 16 Aug 2026 07:43:25 +0000
Message-ID: <524420.rc3791254860@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc3790964074@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc3790964074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3791254860
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +    openFirewall = mkEnableOption "firewall rules for Wings. Will open both the SFTP port 2022 and the apiPort. Disable if you're using a reverse proxy and open 2022 manually.";
> +    domain = mkOption {
> +      type = types.str;
> +      description = "the domain to run Wings on. Must be reachable from the panel and from all clients accessing the panel";
> +    };
> +
> +    environment = mkOption {

Good catch, I changed that back but the change got lost when I accidentally wiped by local branch
