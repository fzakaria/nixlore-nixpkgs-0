From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gren: 0.6.1 -> 0.6.2
Date: Mon, 04 Aug 2025 20:49:12 +0000
Message-ID: <431013.rc2252555580@nixpkgs.nixlore.dev>
In-Reply-To: <431013.patch.6d49ba185f01@nixpkgs.nixlore.dev>
References: <431013@nixpkgs.nixlore.dev> <431013.patch.6d49ba185f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431013#discussion_r2252555580
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gren/update.sh b/pkgs/by-name/gr/gren/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p cabal2nix curl jq nixfmt-rfc-style
> +#!nix-shell -i bash -p cabal2nix curl jq nixfmt-rfc-style nix-update

I just realized that this was changed to use `nixfmt-rfc-style`.
At first I was confused why it was like this, but how I realize that the `release-25.05` branch still has the older nixfmt version.
