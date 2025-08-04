From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gren: 0.6.1 -> 0.6.2
Date: Mon, 04 Aug 2025 20:51:33 +0000
Message-ID: <431013.rc2252559295@nixpkgs.nixlore.dev>
In-Reply-To: <431013.rc2252555580@nixpkgs.nixlore.dev>
References: <431013@nixpkgs.nixlore.dev> <431013.rc2252555580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431013#discussion_r2252559295
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gren/update.sh b/pkgs/by-name/gr/gren/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p cabal2nix curl jq nixfmt-rfc-style
> +#!nix-shell -i bash -p cabal2nix curl jq nixfmt-rfc-style nix-update

Though, there is a `shell.nix` in the root of nixpkgs so that you can run `nix-shell` to enter a shell where you have the correct `nixfmt`.

In any case, we can keep it as `nixfmt-rfc-style`
