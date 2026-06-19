From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-sitelen-pona: init at 1.1.0
Date: Fri, 19 Jun 2026 12:50:21 +0000
Message-ID: <513522.rc3442577091@nixpkgs.nixlore.dev>
In-Reply-To: <513522.rc3205291322@nixpkgs.nixlore.dev>
References: <513522@nixpkgs.nixlore.dev> <513522.rc3205291322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513522#discussion_r3442577091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix b/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    for file in fcitx5/punctuation/*; do
> +      install -Dm644 "$file" "$out/share/fcitx5/punctuation/$(basename "$file")"
> +    done
> +
> +    for file in fcitx5/table/*; do
> +      install -Dm644 "$file" "$out/share/fcitx5/table/$(basename "$file")"
> +    done

The nix store normalises those anyhow, so this does not matter to much, I guess.
