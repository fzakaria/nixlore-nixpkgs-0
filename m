From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Tue, 01 Sep 2026 12:58:17 +0000
Message-ID: <557765.rc3904305646@nixpkgs.nixlore.dev>
In-Reply-To: <557765.patch.70d2c16dcc3b@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.patch.70d2c16dcc3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3904305646
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zerobyte.nix b/nixos/modules/services/web-apps/zerobyte.nix
> @@ -0,0 +1,262 @@
> [...]
> +        RESTIC_HOSTNAME = cfg.resticHostname;
> +        ZEROBYTE_DATABASE_URL = "${cfg.dataDir}/data/zerobyte.db";
> +        RESTIC_PASS_FILE = "${cfg.dataDir}/data/restic.pass";
> +        ZEROBYTE_REPOSITORIES_DIR = "${cfg.dataDir}/repositories";
> +        ZEROBYTE_VOLUMES_DIR = "${cfg.dataDir}/volumes";
> +        RESTIC_CACHE_DIR = "${cfg.dataDir}/restic/cache";
> +        RCLONE_CONFIG_DIR = "${cfg.dataDir}/rclone";
> +        ENABLE_LOCAL_AGENT = lib.boolToString cfg.enableLocalAgent;

This too,
