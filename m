From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jchempaint: init at 3.4-SNAPSHOT-2025-10-15
Date: Sun, 08 Feb 2026 03:35:13 +0000
Message-ID: <454739.rc2778448487@nixpkgs.nixlore.dev>
In-Reply-To: <454739.patch.47715aa69c60@nixpkgs.nixlore.dev>
References: <454739@nixpkgs.nixlore.dev> <454739.patch.47715aa69c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454739#discussion_r2778448487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jc/jchempaint/package.nix b/pkgs/by-name/jc/jchempaint/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    makeWrapper ${jre}/bin/java $out/bin/jchempaint \
> +      --add-flags "-jar $out/share/jchempaint/jchempaint.jar"
> +
> +    # install icons for desktop entry
> +    for size in 16 32 64 128 256 512; do
> +      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
> +      cp src_icons/JChemPaint.iconset/icon_''${size}.png \
> +        $out/share/icons/hicolor/''${size}x''${size}/apps/${pname}.png

```suggestion
        $out/share/icons/hicolor/''${size}x''${size}/apps/jchempaint.png
```
