From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] radicle-node: use canonical release reference, add updateScript, modernize, adopt
Date: Fri, 22 Aug 2025 18:32:26 +0000
Message-ID: <435071.rc2294405669@nixpkgs.nixlore.dev>
In-Reply-To: <435071.rc2294318883@nixpkgs.nixlore.dev>
References: <435071@nixpkgs.nixlore.dev> <435071.rc2294318883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435071#discussion_r2294405669
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-node/update.sh b/pkgs/by-name/ra/radicle-node/update.sh
> @@ -0,0 +1,6 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p coreutils gnused common-updater-scripts nix-update
> +
> +url="https://seed.radicle.xyz/z3gqcJUoA1n9HaHKufZs5FCSGazv5.git"
> +version=$(list-git-tags --url="$url" | tail -1 | sed 's|^releases/||')

Thanks!
