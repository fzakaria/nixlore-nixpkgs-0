From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.elementary-photos: 8.0.1 -> 8.0.2
Date: Wed, 05 Aug 2026 13:16:07 +0000
Message-ID: <549526.patch.06b368ba8a12@nixpkgs.nixlore.dev>
In-Reply-To: <549526@nixpkgs.nixlore.dev>
References: <549526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549526/commits/06b368ba8a12e383b1de9e895bc63016250297d1
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/apps/elementary-photos/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-photos/default.nix b/pkgs/desktops/pantheon/apps/elementary-photos/default.nix
index bfc600dbf8f2..25452f96285d 100644
--- a/pkgs/desktops/pantheon/apps/elementary-photos/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-photos/default.nix
@@ -13,7 +13,7 @@
   libhandy,
   libportal-gtk3,
   geocode-glib_2,
-  gexiv2,
+  gexiv2_0_16,
   libgphoto2,
   granite,
   gst_all_1,
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation rec {
   pname = "elementary-photos";
-  version = "8.0.1";
+  version = "8.0.2";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "photos";
     rev = version;
-    sha256 = "sha256-+aqBeGRisngbH/EALROTr0IZvyrWIlQvFFEgJNfv95Y=";
+    sha256 = "sha256-weJ061ofCwOzq5gFRNxoW1GgSkEkr68cBNbyBfgCECc=";
   };
 
   nativeBuildInputs = [
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     geocode-glib_2
-    gexiv2
+    gexiv2_0_16
     granite
     gtk3
     libexif
