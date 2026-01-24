From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stc: init at 5.0
Date: Sat, 24 Jan 2026 20:09:32 +0000
Message-ID: <483439.rc2724561584@nixpkgs.nixlore.dev>
In-Reply-To: <483439.patch.bff9b4dabe1d@nixpkgs.nixlore.dev>
References: <483439@nixpkgs.nixlore.dev> <483439.patch.bff9b4dabe1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483439#discussion_r2724561584
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stc/package.nix b/pkgs/by-name/st/stc/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    meson
> +    ninja
> +    validatePkgConfig
> +  ];
> +
> +  # pkg-config file is not installed in v5.0
> +  # Upstream added Meson support for generating it in a later commit:
> +  # See https://github.com/stclib/STC/commit/92751b4d04b2d980d640b28bd22a9cd651d77c6a

Maybe we could `fetchpatch` this instead of defining it ourselves?
