From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nexusmods-app: 0.14.3 -> 0.15.2
Date: Fri, 15 Aug 2025 20:40:00 +0000
Message-ID: <433654.rc2279848837@nixpkgs.nixlore.dev>
In-Reply-To: <433654.patch.ee180d457a96@nixpkgs.nixlore.dev>
References: <433654@nixpkgs.nixlore.dev> <433654.patch.ee180d457a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433654#discussion_r2279848837
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/game-hashes/update.sh b/pkgs/by-name/ne/nexusmods-app/game-hashes/update.sh
> @@ -0,0 +1,50 @@
> [...]
> +url=$(echo "$current_url" | sed "s|$old_release_escaped|$new_release_escaped|")
> +
> +echo "Downloading and hashing game_hashes_db" >&2
> +hash=$(
> +  nix --extra-experimental-features nix-command \
> +    hash convert \
> +    --hash-algo sha256 \
> +    --to sri \

```suggestion
    hash convert --hash-algo sha256 --to sri \
```

🤔 ?
