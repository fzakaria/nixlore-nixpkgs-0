From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: 0.15.7 -> 0.15.8
Date: Sun, 09 Nov 2025 21:28:34 +0000
Message-ID: <457210.rc2508335721@nixpkgs.nixlore.dev>
In-Reply-To: <457210.rc2508326282@nixpkgs.nixlore.dev>
References: <457210@nixpkgs.nixlore.dev> <457210.rc2508326282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457210#discussion_r2508335721
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itsycal/update.sh b/pkgs/by-name/it/itsycal/update.sh
> @@ -0,0 +1,34 @@
> [...]
> +    exit 1
> +fi
> +
> +NEW_SHA256=$(fetch_darwin "$LATEST_VERSION")
> +
> +sed -i "s/version = \".*\"/version = \"$LATEST_VERSION\"/" "$NIX_DRV"
> +
> +replace_sha "$NEW_SHA256"

Also as a side note, I had to rebase on latest master locally to run the update script, but that is unrelated to the PR (some biome hash mismatch? feels completely unrelated, weird stuff)
