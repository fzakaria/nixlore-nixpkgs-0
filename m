From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsda-launcher: move icon to spec-compliant location
Date: Sat, 21 Feb 2026 12:09:38 +0000
Message-ID: <492741.patch.3b98354fd39e@nixpkgs.nixlore.dev>
In-Reply-To: <492741@nixpkgs.nixlore.dev>
References: <492741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492741/commits/3b98354fd39e0b6b2282adec4f33aec008c00992
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsda-launcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ds/dsda-launcher/package.nix b/pkgs/by-name/ds/dsda-launcher/package.nix
index 5d9d8e18b914..4fae4594ab93 100644
--- a/pkgs/by-name/ds/dsda-launcher/package.nix
+++ b/pkgs/by-name/ds/dsda-launcher/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     cp ./dsda-launcher $out/bin
     install -Dm444 ../icons/dsda-Launcher.desktop $out/share/applications/dsda-Launcher.desktop
-    install -Dm444 ../icons/dsda-launcher.png $out/share/pixmaps/dsda-launcher.png
+    install -Dm444 ../icons/dsda-launcher.png $out/share/icons/hicolor/1771x1751/apps/dsda-launcher.png
     runHook postInstall
   '';
 
