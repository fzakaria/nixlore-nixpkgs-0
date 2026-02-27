From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-music: remove not spec-compliant icon location
Date: Fri, 27 Feb 2026 23:20:04 +0000
Message-ID: <495024.patch.eaddc9d8bd1a@nixpkgs.nixlore.dev>
In-Reply-To: <495024@nixpkgs.nixlore.dev>
References: <495024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495024/commits/eaddc9d8bd1a423337eadf67f27ed65eb21e28c4
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yandex-music/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
index 8b6832656389..f4bc3c210871 100644
--- a/pkgs/by-name/ya/yandex-music/package.nix
+++ b/pkgs/by-name/ya/yandex-music/package.nix
@@ -102,7 +102,6 @@ stdenvNoCC.mkDerivation rec {
     wrapProgram "$out/bin/yandex-music"                                        \
       --set-default YANDEX_MUSIC_CONFIG "$CONFIG_FILE"
 
-    install -Dm644 "./app/favicon.png" "$out/share/pixmaps/yandex-music.png"
     install -Dm644 "./app/favicon.png" "$out/share/icons/hicolor/48x48/apps/yandex-music.png"
     install -Dm644 "./app/favicon.svg" "$out/share/icons/hicolor/scalable/apps/yandex-music.svg"
 
