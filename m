From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Sat, 14 Feb 2026 10:22:35 +0000
Message-ID: <468728.rc2807318506@nixpkgs.nixlore.dev>
In-Reply-To: <468728.rc2799940623@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev> <468728.rc2799940623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#discussion_r2807318506
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    mv $out/bin/stremio-linux-shell $out/bin/stremio
> +  '';
> +
> +  # Node.js is required to run `server.js`
> +  # Add to `gappsWrapperArgs` to avoid two layers of wrapping.
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib" \

Nice catch, thanks
