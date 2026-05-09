From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] decent-sampler: add update script
Date: Sat, 09 May 2026 10:35:06 +0000
Message-ID: <510404.rc3212996373@nixpkgs.nixlore.dev>
In-Reply-To: <510404.patch.92ecd1bb2a7f@nixpkgs.nixlore.dev>
References: <510404@nixpkgs.nixlore.dev> <510404.patch.92ecd1bb2a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510404#discussion_r3212996373
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/update.sh b/pkgs/by-name/de/decent-sampler/update.sh
> @@ -0,0 +1,6 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl coreutils gnused gnugrep xmlstarlet nix jq

have you tested this script?
i think you need `common-updater-scripts` for `update-source-version`
also you can probably remove `coreutils`, `gnused`, `gnugrep`, `nix` and `jq`
