From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 27 Jan 2026 12:10:47 +0000
Message-ID: <479368.rc2731715958@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2731216038@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2731216038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2731715958
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/update.sh b/pkgs/by-name/hy/hytale-launcher/update.sh
> @@ -0,0 +1,45 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p bash curl cacert jq nix nix-prefetch common-updater-scripts

> Thanks, I tried it and it works now, I wonder why it failed for me last time.

I think it might have failed before, because of the missing `-I nixpkgs=./.` for `nix-prefetch`.
