From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] porymap: init at 6.3.1
Date: Wed, 13 May 2026 05:36:47 +0000
Message-ID: <518264.rc3231741468@nixpkgs.nixlore.dev>
In-Reply-To: <518264.patch.d59663f0ebcc@nixpkgs.nixlore.dev>
References: <518264@nixpkgs.nixlore.dev> <518264.patch.d59663f0ebcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518264#discussion_r3231741468
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porymap/package.nix b/pkgs/by-name/po/porymap/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    icon_file=$(ls porymap-*.png | sort -V | tail -n 1)
> +    install -Dm644 "''${icon_file:-porymap.png}" $out/share/icons/hicolor/256x256/apps/porymap.png
> +  '';
> +
> +  meta = {
> +    description = "A map editor for the Pokémon generation 3 decompilation projects";
> +    homepage = "https://github.com/huderlem/porymap";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.lgpl3Only;
```
