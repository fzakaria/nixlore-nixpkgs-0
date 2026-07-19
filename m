From: "MATE-linux" <mdontsov2010@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] extera-next: Add copyDesktopItems to nativeBuildInputs and fix .desktop file name
Date: Sun, 19 Jul 2026 16:15:11 +0000
Message-ID: <543540.patch.06953c23eadb@nixpkgs.nixlore.dev>
In-Reply-To: <543540@nixpkgs.nixlore.dev>
References: <543540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540/commits/06953c23eadb7e7d120278601b625b709663adf6
X-GitHub-Login: MATE-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extera-next/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/extera-next/package.nix b/pkgs/by-name/ex/extera-next/package.nix
index 832686aced48..4d364233f92d 100644
--- a/pkgs/by-name/ex/extera-next/package.nix
+++ b/pkgs/by-name/ex/extera-next/package.nix
@@ -15,6 +15,7 @@
   keybinder3,
   libsecret,
   patchelf,
+  copyDesktopItems,
 
   callPackage,
   # A web version will be prepared later
@@ -81,6 +82,7 @@ flutter341.buildFlutterApplication (
       pkg-config
       imagemagick
       patchelf
+      copyDesktopItems
     ];
 
     buildInputs = [
@@ -96,7 +98,7 @@ flutter341.buildFlutterApplication (
 
     desktopItems = [
       (makeDesktopItem {
-        name = "Extera Next";
+        name = "extera-next";
         exec = "extera-next";
         icon = "extera-next";
         desktopName = "Extera Next";
