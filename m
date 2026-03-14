From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmium: init at 0.0.16
Date: Sat, 14 Mar 2026 00:35:11 +0000
Message-ID: <497201.rc2934349323@nixpkgs.nixlore.dev>
In-Reply-To: <497201.patch.e746eabfd16d@nixpkgs.nixlore.dev>
References: <497201@nixpkgs.nixlore.dev> <497201.patch.e746eabfd16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497201#discussion_r2934349323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    libxcomposite
> +    libxdamage
> +    libxrandr
> +    libxkbcommon
> +    libgbm
> +    nspr
> +    nss
> +    gtk3

All those libraries most likely do not belong here. autoPatchelfHook and makeShellWrapper do.
