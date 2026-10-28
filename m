From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] android-file-transfer: Add azuwis to meta.maintainers
Date: Wed, 28 Oct 2026 08:15:11 +0000
Message-ID: <579963.patch.b9621b22fe78@nixpkgs.nixlore.dev>
In-Reply-To: <579963@nixpkgs.nixlore.dev>
References: <579963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579963/commits/b9621b22fe7891db93a82ab2f811b19addcf29bf
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-file-transfer/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/android-file-transfer/package.nix b/pkgs/by-name/an/android-file-transfer/package.nix
index 08fd8f9d9794..b135d5949546 100644
--- a/pkgs/by-name/an/android-file-transfer/package.nix
+++ b/pkgs/by-name/an/android-file-transfer/package.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     qt6.wrapQtAppsHook
   ];
+
   buildInputs = [
     fuse3
     qt6.qtbase
@@ -41,7 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Reliable MTP client with minimalistic UI";
     homepage = "https://whoozle.github.io/android-file-transfer-linux/";
     license = lib.licenses.lgpl21Plus;
-    maintainers = [ lib.maintainers.xaverdh ];
+    maintainers = with lib.maintainers; [
+      azuwis
+      xaverdh
+    ];
     platforms = lib.platforms.unix;
   };
 })
