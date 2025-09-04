From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: 3.0.41 -> 3.0.47, build from source not binary
Date: Thu, 04 Sep 2025 21:14:18 +0000
Message-ID: <437604.rc2323562433@nixpkgs.nixlore.dev>
In-Reply-To: <437604.patch.0c61a5ac88ab@nixpkgs.nixlore.dev>
References: <437604@nixpkgs.nixlore.dev> <437604.patch.0c61a5ac88ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437604#discussion_r2323562433
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
> @@ -1,54 +1,119 @@
> [...]
> +  preInstall = ''
> +    mkdir -p $out/share/pixmaps
> +    cp $src/assets/icons/app/${iconPrefix}.${iconSuffix} $out/share/pixmaps/${packageName}.${iconSuffix}
> +    cp $src/assets/icons/app/${iconPrefix}Notification.${iconSuffix} $out/share/pixmaps/${packageName}-notification.${iconSuffix}
> +  '';
> +
> +  # Create binary wrapper and desktopItem
> +  # desktopItem auto-creates the .app bundle for Darwin

```suggestion
```
