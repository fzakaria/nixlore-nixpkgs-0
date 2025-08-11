From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add command option
Date: Mon, 11 Aug 2025 19:25:23 +0000
Message-ID: <432329.rc2267801626@nixpkgs.nixlore.dev>
In-Reply-To: <432329.rc2266093737@nixpkgs.nixlore.dev>
References: <432329@nixpkgs.nixlore.dev> <432329.rc2266093737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432329#discussion_r2267801626
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -146,6 +146,19 @@ in
> [...]
> +              default = [ ];
> +              description = ''
> +                Command to pass to --stdin-from-command. If null or an empty array, and `paths`/`dynamicFilesFrom`
> +                are also null, no backup command will be run.
> +              '';
> +              example = [
> +                "sudo -u postgres pg_dumpall"
> +                "/home/user/backup"

I've pushed the bit that fixes this - let me know if you see any issues
