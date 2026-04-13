From: "K1-mikaze" <K1mikaze@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dynamic-music-pill: formatting file content
Date: Mon, 13 Apr 2026 16:25:31 +0000
Message-ID: <509619.patch.12e3513439a5@nixpkgs.nixlore.dev>
In-Reply-To: <509619@nixpkgs.nixlore.dev>
References: <509619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509619/commits/12e3513439a51a3054d2c6a1ba05f9d7253ebd7c
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/dynamic-music-pill/default.nix    | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/dynamic-music-pill/default.nix b/pkgs/desktops/gnome/extensions/dynamic-music-pill/default.nix
index 9e49da1d1adc..39320bc0f3f3 100644
--- a/pkgs/desktops/gnome/extensions/dynamic-music-pill/default.nix
+++ b/pkgs/desktops/gnome/extensions/dynamic-music-pill/default.nix
@@ -43,14 +43,6 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = {
-    description = "An elegant, pill-shaped music player for your desktop. Features a smooth audio visualizer, scrolling text, and seamless integration with Dash-to-Dock and the Top Panel.";
-    longDescription = "An elegant, pill-shaped music player for your desktop. Features a smooth audio visualizer, scrolling text, and seamless integration with Dash-to-Dock and the Top Panel.";
-    homepage = "https://github.com/Andbal23/dynamic-music-pill";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-  };
-
   passthru = {
     extensionPortalSlug = "dynamic-music-pill";
     extensionUuid = "dynamic-music-pill@andbal";
@@ -58,4 +50,12 @@ stdenv.mkDerivation {
       gnome-extensions = nixosTests.gnome-extensions;
     };
   };
+
+  meta = {
+    description = "An elegant, pill-shaped music player for your desktop. Features a smooth audio visualizer, scrolling text, and seamless integration with Dash-to-Dock and the Top Panel.";
+    longDescription = "An elegant, pill-shaped music player for your desktop. Features a smooth audio visualizer, scrolling text, and seamless integration with Dash-to-Dock and the Top Panel.";
+    homepage = "https://github.com/Andbal23/dynamic-music-pill";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+  };
 }
