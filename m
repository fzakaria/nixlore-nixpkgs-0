From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawy: init at 1.0.0-alpha-unstable-2025-11-16
Date: Mon, 17 Nov 2025 02:58:07 +0000
Message-ID: <462071.rc2532509345@nixpkgs.nixlore.dev>
In-Reply-To: <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev> <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071#discussion_r2532509345
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    done
> +
> +    install -D --mode=644 \
> +      "$src"/assets/logo.svg \
> +      "$out"/share/icons/hicolor/scalable/apps/drawy.svg
> +
> +    install -D --mode=644 \
> +      "$src"/deploy/appimage/AppDir/usr/share/applications/drawy.desktop \

```suggestion
        assets/logo-$size.png "$iconDir"/drawy.png
    done

    install -D --mode=644 \
      assets/logo.svg \
      "$out"/share/icons/hicolor/scalable/apps/drawy.svg

    install -D --mode=644 \
      deploy/appimage/AppDir/usr/share/applications/drawy.desktop \
```
