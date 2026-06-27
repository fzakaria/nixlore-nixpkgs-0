From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: add `virtualisation.writableStore`
Date: Sat, 27 Jun 2026 10:02:07 +0000
Message-ID: <528685.rc3485806585@nixpkgs.nixlore.dev>
In-Reply-To: <528685.rc3482248871@nixpkgs.nixlore.dev>
References: <528685@nixpkgs.nixlore.dev> <528685.rc3482248871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528685#discussion_r3485806585
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -143,9 +159,56 @@ in
> [...]
> +                ${pkgs.coreutils}/bin/mkdir "$target"
> +              else
> +                : > "$target"
> +              fi
> +              ${pkgs.util-linux}/bin/mount --bind "$entry" "$target"
> +            done < ${closure}/store-paths
> +            : > "$RUN_NSPAWN_STORE_DIR/.populated"
> +          fi

@KiaraGrouwstra Any particular reason you deleted your response here?
