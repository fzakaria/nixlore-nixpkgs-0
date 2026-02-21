From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clonehero: move icon to spec-compliant location
Date: Sat, 21 Feb 2026 11:37:05 +0000
Message-ID: <492729.patch.31973e1d6fbc@nixpkgs.nixlore.dev>
In-Reply-To: <492729@nixpkgs.nixlore.dev>
References: <492729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492729/commits/31973e1d6fbcfdc8766d60cfca3e29dd696a5894
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clonehero/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index 8133d140a201..9dcdf42391d4 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -76,10 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 clonehero "$out/bin/clonehero"
     install -Dm644 UnityPlayer.so "$out/libexec/clonehero/UnityPlayer.so"
 
-    mkdir -p "$out/share/pixmaps"
+    mkdir -p "$out/share/icons/hicolor/128x128/apps"
     cp -r clonehero_Data "$out/share/clonehero"
     ln -s "$out/share/clonehero" "$out/bin/clonehero_Data"
-    ln -s "$out/share/clonehero/Resources/UnityPlayer.png" "$out/share/pixmaps/clonehero.png"
+    ln -s "$out/share/clonehero/Resources/UnityPlayer.png" "$out/share/icons/hicolor/128x128/apps/clonehero.png"
     install -Dm644 "$desktopItem/share/applications/clonehero.desktop" "$out/share/applications/clonehero.desktop"
 
     mkdir -p "$doc/share/doc/clonehero"
