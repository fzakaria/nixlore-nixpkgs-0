From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qbt_go: init at v2.2.0
Date: Fri, 26 Dec 2025 21:09:34 +0000
Message-ID: <474398.rc2648671777@nixpkgs.nixlore.dev>
In-Reply-To: <474398.patch.64132ec18748@nixpkgs.nixlore.dev>
References: <474398@nixpkgs.nixlore.dev> <474398.patch.64132ec18748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474398#discussion_r2648671777
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbt_go/package.nix b/pkgs/by-name/qb/qbt_go/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A cli to manage qBittorrent. Add torrents, categories, tags, reannounce and import from other clients";
> +    homepage = "https://github.com/ludviglundgren/qbittorrent-cli";
> +    license = licenses.mit;
> +    platforms = platforms.linux ++ platforms.darwin;
> +    maintainers = with maintainers; [ chungyinleo ];

```suggestion
    license = lib.licenses.mit;
    platforms = with lib.platforms; linux ++ darwin;
    maintainers = with lib.maintainers; [ chungyinleo ];
```
