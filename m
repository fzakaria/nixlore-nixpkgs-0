From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musicfree-desktop: init at 0.0.8
Date: Wed, 18 Mar 2026 14:38:16 +0000
Message-ID: <427080.rc2953898359@nixpkgs.nixlore.dev>
In-Reply-To: <427080.rc2953770203@nixpkgs.nixlore.dev>
References: <427080@nixpkgs.nixlore.dev> <427080.rc2953770203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427080#discussion_r2953898359
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musicfree-desktop/package.nix b/pkgs/by-name/mu/musicfree-desktop/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    # tell electron-packager to look for Electron zips in a local dir
> +    # instead of downloading them from the internet
> +    ./electron-zip-dir.patch
> +
> +    # Do not open devtools on startup.
> +    # ELECTRON_FORCE_IS_PACKAGED=1 should also do the trick,
> +    # but it causes weird problem of being unable to look up the resource dir
> +    ./no-startup-dev-tools.patch

The first patch will change every update. The second and third patch is specifically for nixpkgs. I don't think any of them can be upstreamed.
