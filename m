From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyMediaManager: init at 5.3.2
Date: Fri, 21 Aug 2026 19:41:19 +0000
Message-ID: <543024.rc3833162245@nixpkgs.nixlore.dev>
In-Reply-To: <543024.patch.13c15eb6bf90@nixpkgs.nixlore.dev>
References: <543024@nixpkgs.nixlore.dev> <543024.patch.13c15eb6bf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543024#discussion_r3833162245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +    for size in 16 32 48 64 128; do
> +      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +      magick -background none $out/share/pixmaps/tinyMediaManager.png -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/tinyMediaManager.png
> +    done
> +
> +    # change startup settings
> +    # suppress autoupdate
> +    # it should use PATH and not shipped binaries

```suggestion
    # change startup settings to disable auto updates and use tools from PATH instead the shipped binaries
```
