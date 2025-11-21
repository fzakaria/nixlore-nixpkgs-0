From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql_13: drop as it's EOL
Date: Fri, 21 Nov 2025 14:55:30 +0000
Message-ID: <462543.rc2550029607@nixpkgs.nixlore.dev>
In-Reply-To: <462543.rc2537729908@nixpkgs.nixlore.dev>
References: <462543@nixpkgs.nixlore.dev> <462543.rc2537729908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462543#discussion_r2550029607
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -229,22 +229,7 @@ The upgrade process is:
> [...]
> -     ::: {.warning}
> -     The next step removes the old state-directory!
> -     :::
> -
> -     ```
> -     $ ./delete_old_cluster.sh
> -     ```
> +  5. After the upgrade it's advisable to analyze the new cluster with the `vacuumdb` command printed by the upgrades script.

The `delete_old_cluster` thing only removes `/var/lib/postgresql/X` with `X` being the version you upgraded from.

Nothing too crucial.
