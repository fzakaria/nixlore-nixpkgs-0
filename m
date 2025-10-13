From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-completion-sync: init at 0.3.3
Date: Mon, 13 Oct 2025 14:52:56 +0000
Message-ID: <451695.rc2426584964@nixpkgs.nixlore.dev>
In-Reply-To: <451695.patch.60da627bb15b@nixpkgs.nixlore.dev>
References: <451695@nixpkgs.nixlore.dev> <451695.patch.60da627bb15b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451695#discussion_r2426584964
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-completion-sync/package.nix b/pkgs/by-name/zs/zsh-completion-sync/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Automatically loads completions added dynamically to FPATH or XDG_DATA_DIRS";
> +    homepage = "https://github.com/BronzeDeer/zsh-completion-sync";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ ambroisie ];

@BronzeDeer do you want to be a maintainer for the package?
