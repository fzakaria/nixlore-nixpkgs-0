From: "robinheghan" <robinheghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gren: 0.6.1 -> 0.6.2
Date: Tue, 05 Aug 2025 05:19:32 +0000
Message-ID: <431013.rc2253134963@nixpkgs.nixlore.dev>
In-Reply-To: <431013.rc2252555580@nixpkgs.nixlore.dev>
References: <431013@nixpkgs.nixlore.dev> <431013.rc2252555580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431013#discussion_r2253134963
X-GitHub-Login: robinheghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gren/update.sh b/pkgs/by-name/gr/gren/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p cabal2nix curl jq nixfmt-rfc-style
> +#!nix-shell -i bash -p cabal2nix curl jq nixfmt-rfc-style nix-update

I found this earlier commit where they dropped `nixfmt-rfc-style` from this line: b68cc636d3d150925699486e3122a1d8da4e4984

Doing the same.
