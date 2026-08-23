From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokemmo-installer: drop, pokemmo: init at 32920
Date: Sun, 23 Aug 2026 03:55:07 +0000
Message-ID: <554418.rc3837652675@nixpkgs.nixlore.dev>
In-Reply-To: <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
References: <554418@nixpkgs.nixlore.dev> <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554418#discussion_r3837652675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemmo/update.sh b/pkgs/by-name/po/pokemmo/update.sh
> @@ -0,0 +1,64 @@
> [...]
> +
> +echo "Updating pokemmo: revision $old_revision -> $revision, launcher version $old_launcher_version -> $launcher_version"
> +
> +# The server ignores the r= query parameter, so prefetch from the
> +# stable URL. The pinned hash covers the ?r= URL too, since the
> +# content is the same.
> +prefetch_out="$(nix-prefetch-url --print-path \
> +  https://dl.pokemmo.com/live/current/PokeMMO-Client.zip)"

```suggestion
prefetch_out="$(nix-prefetch-url --print-path https://dl.pokemmo.com/live/current/PokeMMO-Client.zip)"
```
