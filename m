From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokemmo-installer: drop, pokemmo: init at 32920
Date: Sun, 20 Sep 2026 15:29:43 +0000
Message-ID: <554418.rc4057300094@nixpkgs.nixlore.dev>
In-Reply-To: <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
References: <554418@nixpkgs.nixlore.dev> <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554418#discussion_r4057300094
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemmo/package.nix b/pkgs/by-name/po/pokemmo/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +
> +            for size in 16 32 128; do
> +              install -Dm644 data/icons/"$size"x"$size".png \
> +                "$out"/share/icons/hicolor/"$size"x"$size"/apps/pokemmo.png
> +            done
> +
> +            mkdir "$out"/share/pokemmo
> +            cp --recursive data "$_"

I'd rather avoid the `$_` if possible
