From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add command option
Date: Mon, 11 Aug 2025 09:07:44 +0000
Message-ID: <432329.rc2266093737@nixpkgs.nixlore.dev>
In-Reply-To: <432329.patch.6434cf0b18be@nixpkgs.nixlore.dev>
References: <432329@nixpkgs.nixlore.dev> <432329.patch.6434cf0b18be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432329#discussion_r2266093737
X-GitHub-Login: Mindavi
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

```suggestion
                "/home/user/backup.sh"
```

Maybe that's a bit clearer to show the intention
