From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy-bin: 1.35.1 -> 1.35.2
Date: Thu, 04 Sep 2025 14:02:08 +0000
Message-ID: <440175.rc2322293196@nixpkgs.nixlore.dev>
In-Reply-To: <440175.patch.5ca7dc104919@nixpkgs.nixlore.dev>
References: <440175@nixpkgs.nixlore.dev> <440175.patch.5ca7dc104919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440175#discussion_r2322293196
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envoy-bin/update.sh b/pkgs/by-name/en/envoy-bin/update.sh
> @@ -1,24 +1,24 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p curl gnused gawk nix-prefetch common-updater-scripts jq
> +#!nix-shell -i bash -p common-updater-scripts coreutils gnused ripgrep

ripgrep missing was causing the bot to fail

https://r.ryantm.com/log/envoy-bin/2025-08-26.log
