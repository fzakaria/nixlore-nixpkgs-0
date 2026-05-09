From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] decent-sampler: add update script
Date: Sat, 09 May 2026 10:58:53 +0000
Message-ID: <510404.rc3213032876@nixpkgs.nixlore.dev>
In-Reply-To: <510404.rc3212996373@nixpkgs.nixlore.dev>
References: <510404@nixpkgs.nixlore.dev> <510404.rc3212996373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510404#discussion_r3213032876
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/update.sh b/pkgs/by-name/de/decent-sampler/update.sh
> @@ -0,0 +1,6 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl coreutils gnused gnugrep xmlstarlet nix jq

Apologies! Have removed the spurious inputs and added the correct ones, i.e. `common-updater-scripts`. Have tested by running `pkgs/by-name/de/decent-sampler/update.sh` and the update script works. Have force pushed the changes. Many thanks.
