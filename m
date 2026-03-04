From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pied: move icon to spec-compliant location
Date: Wed, 04 Mar 2026 02:57:33 +0000
Message-ID: <496461.patch.1252bc318489@nixpkgs.nixlore.dev>
In-Reply-To: <496461@nixpkgs.nixlore.dev>
References: <496461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496461/commits/1252bc3184899f181f66219b3494b4bb9757e11e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pied/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
index b76499e7f527..5f80a844cd30 100644
--- a/pkgs/by-name/pi/pied/package.nix
+++ b/pkgs/by-name/pi/pied/package.nix
@@ -29,7 +29,7 @@ flutter329.buildFlutterApplication rec {
 
   postInstall = ''
     install -D flatpak/com.mikeasoft.pied.desktop -t $out/share/applications
-    install -D flatpak/com.mikeasoft.pied.png -t $out/share/pixmaps
+    install -D flatpak/com.mikeasoft.pied.png -t $out/share/icons/hicolor/256x256/apps
   '';
 
   meta = {
