From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] worm-hole: init at 4.1.1
Date: Sat, 06 Jun 2026 17:47:37 +0000
Message-ID: <528166.rc3367968280@nixpkgs.nixlore.dev>
In-Reply-To: <528166.patch.ae5cbb57df0c@nixpkgs.nixlore.dev>
References: <528166@nixpkgs.nixlore.dev> <528166.patch.ae5cbb57df0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528166#discussion_r3367968280
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worm-hole/package.nix b/pkgs/by-name/wo/worm-hole/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    description = "CLI tool to easily jump between directories";
> +    homepage = "https://gitlab.com/Rignchen/worm_hole";
> +    changelog = "https://gitlab.com/Rignchen/worm_hole/-/releases/v${finalAttrs.version}";
> +    maintainers = with lib.maintainers; [ rignchen ];
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
> +  };
> +  __structuredAttrs = true;

pretty sure meta should always be the last element in a derivation for convenience. i put `__structuredAttrs` 2 lines below `version = ...`.
