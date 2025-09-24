From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 2.0.3-19876
Date: Wed, 24 Sep 2025 13:04:41 +0000
Message-ID: <441982.rc2375731146@nixpkgs.nixlore.dev>
In-Reply-To: <441982.patch.51785d8f0c33@nixpkgs.nixlore.dev>
References: <441982@nixpkgs.nixlore.dev> <441982.patch.51785d8f0c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441982#discussion_r2375731146
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/update.sh b/pkgs/by-name/or/orbstack/update.sh
> @@ -0,0 +1,24 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl common-updater-scripts

Do we need to add grep and gnused here?
