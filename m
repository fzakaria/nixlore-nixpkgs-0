From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] homepage-dashboard: 1.3.2 -> 1.4.6
Date: Mon, 25 Aug 2025 22:47:25 +0000
Message-ID: <430906.rc2299302492@nixpkgs.nixlore.dev>
In-Reply-To: <430906.patch.4b1d8433465b@nixpkgs.nixlore.dev>
References: <430906@nixpkgs.nixlore.dev> <430906.patch.4b1d8433465b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430906#discussion_r2299302492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homepage-dashboard/update.sh b/pkgs/by-name/ho/homepage-dashboard/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -I nixpkgs=./. -i bash -p curl jq git pnpm_10 sd
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq git nodejs pnpm sd

Would be nice to not having to download sd here but whatever
