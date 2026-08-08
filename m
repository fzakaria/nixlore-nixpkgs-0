From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archon-lite: 9.4.36 -> 9.5.0
Date: Sat, 08 Aug 2026 15:57:09 +0000
Message-ID: <550393.rc3741018124@nixpkgs.nixlore.dev>
In-Reply-To: <550393.patch.85615ea409d3@nixpkgs.nixlore.dev>
References: <550393@nixpkgs.nixlore.dev> <550393.patch.85615ea409d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550393#discussion_r3741018124
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archon-lite/package.nix b/pkgs/by-name/ar/archon-lite/package.nix
> @@ -7,23 +7,22 @@
> [...]
> -    cp -r ${finalAttrs.contents}/usr/share/icons/hicolor/512x512/apps/'Archon App Lite.png' $out/share/icons/hicolor/512x512/apps/archon-lite.png
> +    cp -r ${finalAttrs.contents}/usr/share/icons/hicolor/512x512/apps/archon-lite.png $out/share/icons/hicolor/512x512/apps/archon-lite.png
>      chmod -R +w $out/share/
>      test ! -e $out/share/icons/hicolor/0x0 # check for regression of https://github.com/electron-userland/electron-builder/issues/5294
> -    cp ${finalAttrs.contents}/'Archon App Lite.desktop' $out/share/applications/archon-lite.desktop
> +    cp ${finalAttrs.contents}/archon-lite.desktop $out/share/applications/archon-lite.desktop
>      substituteInPlace $out/share/applications/archon-lite.desktop \
>        --replace-fail "Exec=AppRun --no-sandbox" "Exec=archon-lite" \

```suggestion
      --replace-fail "Exec=AppRun --no-sandbox" "Exec=archon-lite"
```
Nitpick: Remove extraneous line break
