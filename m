From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.php-cs-fixer: add updateScript
Date: Thu, 05 Mar 2026 11:14:51 +0000
Message-ID: <496857.rc2889340596@nixpkgs.nixlore.dev>
In-Reply-To: <496857.patch.42d97148a41b@nixpkgs.nixlore.dev>
References: <496857@nixpkgs.nixlore.dev> <496857.patch.42d97148a41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496857#discussion_r2889340596
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/php-cs-fixer/update.sh b/pkgs/development/php-packages/php-cs-fixer/update.sh
> @@ -0,0 +1,30 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq php82.packages.composer nix-update coreutils

I'm not sure if we have a better way to get the lowest supported version. I'm open to suggestions.
