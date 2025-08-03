From: "KainAlive" <KainAlive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_COSMIC_Desktop:_Panel_and_Bar_do_not_show_some_icons_when_u?= =?utf-8?q?sing_the_COSMIC_icon_pack=E2=80=94no_icons_for_COSMIC_apps_appe?= =?utf-8?q?ar_when_using_another_icon_pack?=
Date: Sun, 03 Aug 2025 09:16:12 +0000
Message-ID: <428005.c3148282956@nixpkgs.nixlore.dev>
In-Reply-To: <428005@nixpkgs.nixlore.dev>
References: <428005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428005#issuecomment-3148282956
X-GitHub-Login: KainAlive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem!
```
❯ fd com.system76.CosmicFiles /run/current-system/sw/share/icons
/run/current-system/sw/share/icons/hicolor/128x128/apps/com.system76.CosmicFiles.svg
/run/current-system/sw/share/icons/hicolor/16x16/apps/com.system76.CosmicFiles.svg
/run/current-system/sw/share/icons/hicolor/24x24/apps/com.system76.CosmicFiles.svg
/run/current-system/sw/share/icons/hicolor/256x256/apps/com.system76.CosmicFiles.svg
/run/current-system/sw/share/icons/hicolor/32x32/apps/com.system76.CosmicFiles.svg
/run/current-system/sw/share/icons/hicolor/48x48/apps/com.system76.CosmicFiles.svg
/run/current-system/sw/share/icons/hicolor/64x64/apps/com.system76.CosmicFiles.svg
```
```
❯ fd com.system76.CosmicFiles /run/current-system/sw/share/icons --print0 | xargs -0 realpath
/nix/store/jvbqngg5gld8653fqjw6xkfpf3741bpc-cosmic-files-1.0.0-alpha.7/share/icons/hicolor/128x128/apps/com.system76.CosmicFiles.svg
/nix/store/jvbqngg5gld8653fqjw6xkfpf3741bpc-cosmic-files-1.0.0-alpha.7/share/icons/hicolor/16x16/apps/com.system76.CosmicFiles.svg
/nix/store/jvbqngg5gld8653fqjw6xkfpf3741bpc-cosmic-files-1.0.0-alpha.7/share/icons/hicolor/24x24/apps/com.system76.CosmicFiles.svg
/nix/store/jvbqngg5gld8653fqjw6xkfpf3741bpc-cosmic-files-1.0.0-alpha.7/share/icons/hicolor/256x256/apps/com.system76.CosmicFiles.svg
/nix/store/jvbqngg5gld8653fqjw6xkfpf3741bpc-cosmic-files-1.0.0-alpha.7/share/icons/hicolor/32x32/apps/com.system76.CosmicFiles.svg
/nix/store/jvbqngg5gld8653fqjw6xkfpf3741bpc-cosmic-files-1.0.0-alpha.7/share/icons/hicolor/48x48/apps/com.system76.CosmicFiles.svg
/nix/store/jvbqngg5gld8653fqjw6xkfpf3741bpc-cosmic-files-1.0.0-alpha.7/share/icons/hicolor/64x64/apps/com.system76.CosmicFiles.svg
```
