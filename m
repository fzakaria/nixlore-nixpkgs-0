From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dirbuster: move icon to spec-compliant location
Date: Sat, 21 Feb 2026 11:57:37 +0000
Message-ID: <492736.patch.642af770e99e@nixpkgs.nixlore.dev>
In-Reply-To: <492736@nixpkgs.nixlore.dev>
References: <492736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492736/commits/642af770e99e7a40ec5092362b1f26d725903eea
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dirbuster/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dirbuster/package.nix b/pkgs/by-name/di/dirbuster/package.nix
index 895d74e19a87..5fd89b894130 100644
--- a/pkgs/by-name/di/dirbuster/package.nix
+++ b/pkgs/by-name/di/dirbuster/package.nix
@@ -54,9 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
     done
 
     # Extract embedded desktop icon
-    mkdir -p $out/share/pixmaps
+    mkdir -p $out/share/icons/hicolor/96x88/apps
     unzip $JAR
-    strings com/sittinglittleduck/DirBuster/ImageCreator.class | grep iVBORw0KG | base64 -d > $out/share/pixmaps/dirbuster.png
+    strings com/sittinglittleduck/DirBuster/ImageCreator.class | grep iVBORw0KG | base64 -d > $out/share/icons/hicolor/96x88/apps/dirbuster.png
 
     runHook postInstall
   '';
