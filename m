From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 2.0.3-19876
Date: Wed, 24 Sep 2025 13:22:53 +0000
Message-ID: <441982.rc2375786101@nixpkgs.nixlore.dev>
In-Reply-To: <441982.rc2375731146@nixpkgs.nixlore.dev>
References: <441982@nixpkgs.nixlore.dev> <441982.rc2375731146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441982#discussion_r2375786101
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/update.sh b/pkgs/by-name/or/orbstack/update.sh
> @@ -0,0 +1,24 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl common-updater-scripts

Thanks. Looks like coreutils and gawk should have been in there too.
