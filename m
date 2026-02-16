From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultimate-doom-builder: init at 0-unstable-2026-02-01
Date: Mon, 16 Feb 2026 23:37:47 +0000
Message-ID: <487610.rc2814379136@nixpkgs.nixlore.dev>
In-Reply-To: <487610.patch.0febcd881786@nixpkgs.nixlore.dev>
References: <487610@nixpkgs.nixlore.dev> <487610.patch.0febcd881786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487610#discussion_r2814379136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultimate-doom-builder/package.nix b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +          libpng
> +          libx11
> +        ]
> +      }"
> +
> +    ln -s $out/opt/UltimateDoomBuilder/builder $out/bin/ultimate-doom-builder
> +
> +    cp $src/flatpak/icons/64x64/io.github.ultimatedoombuilder.ultimatedoombuilder.png $out/share/icons/hicolor/64x64/apps/ultimate-doom-builder.png

```suggestion
    cp flatpak/icons/64x64/io.github.ultimatedoombuilder.ultimatedoombuilder.png $out/share/icons/hicolor/64x64/apps/ultimate-doom-builder.png
```
otherwise patches or changes do not apply
