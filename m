From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsda-launcher: 1.4 -> 1.5.2
Date: Tue, 29 Sep 2026 13:00:58 +0000
Message-ID: <568250.patch.921824ba9e1d@nixpkgs.nixlore.dev>
In-Reply-To: <568250@nixpkgs.nixlore.dev>
References: <568250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568250/commits/921824ba9e1da30ee3fb90eb51ace930c184acfd
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsda-launcher/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ds/dsda-launcher/package.nix b/pkgs/by-name/ds/dsda-launcher/package.nix
index 5d9d8e18b914..1f02682de9fe 100644
--- a/pkgs/by-name/ds/dsda-launcher/package.nix
+++ b/pkgs/by-name/ds/dsda-launcher/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dsda-launcher";
-  version = "1.4";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "Pedro-Beirao";
     repo = "dsda-launcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OMgxhb+9GdLK00nl/df9QiYYewr+YEjdX2KjQWvu1mk=";
+    hash = "sha256-lk4MtITvJKh6p3x8KhJl3Yqs4VJjSr2aJTIaGmyABpQ=";
   };
 
   nativeBuildInputs = [
@@ -40,8 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
     mkdir -p $out/bin
     cp ./dsda-launcher $out/bin
-    install -Dm444 ../icons/dsda-Launcher.desktop $out/share/applications/dsda-Launcher.desktop
-    install -Dm444 ../icons/dsda-launcher.png $out/share/pixmaps/dsda-launcher.png
+    install -Dm444 ../../dist/linux/eu.pedro_beirao.dsda-launcher.desktop $out/share/applications/dsda-launcher.desktop
+    install -Dm444 ../../dist/icons/eu.pedro_beirao.dsda-launcher.svg $out/share/icons/hicolor/scalable/apps/eu.pedro_beirao.dsda-launcher.svg
     runHook postInstall
   '';
 
