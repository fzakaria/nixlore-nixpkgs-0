From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intiface-central: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 21:13:21 +0000
Message-ID: <495967.patch.02865537ed1b@nixpkgs.nixlore.dev>
In-Reply-To: <495967@nixpkgs.nixlore.dev>
References: <495967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495967/commits/02865537ed1bd89689dce87cf629ef7b13458885
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intiface-central/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intiface-central/package.nix b/pkgs/by-name/in/intiface-central/package.nix
index 7d0f211678ca..10b3d4895487 100644
--- a/pkgs/by-name/in/intiface-central/package.nix
+++ b/pkgs/by-name/in/intiface-central/package.nix
@@ -151,7 +151,7 @@ flutter338.buildFlutterApplication {
   extraWrapProgramArgs = "--chdir $out/app/intiface-central";
 
   postInstall = ''
-    install -Dm644 $out/app/intiface-central/data/flutter_assets/assets/icons/intiface_central_icon.png $out/share/pixmaps/intiface-central.png
+    install -Dm644 $out/app/intiface-central/data/flutter_assets/assets/icons/intiface_central_icon.png $out/share/icons/hicolor/512x512/apps/intiface-central.png
   '';
 
   desktopItems = [
