From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmium: init at 0.0.16
Date: Mon, 16 Mar 2026 06:06:13 +0000
Message-ID: <497201.rc2938342094@nixpkgs.nixlore.dev>
In-Reply-To: <497201.rc2934349323@nixpkgs.nixlore.dev>
References: <497201@nixpkgs.nixlore.dev> <497201.rc2934349323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497201#discussion_r2938342094
X-GitHub-Login: applePrincess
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

Yes, change to `buildInputs` since those libraries are runtime dependencies rather than build-time dependencies.
