From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop khushraj
Date: Mon, 23 Mar 2026 19:21:42 +0000
Message-ID: <502777.patch.9be0e0aa5229@nixpkgs.nixlore.dev>
In-Reply-To: <502777@nixpkgs.nixlore.dev>
References: <502777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502777/commits/9be0e0aa5229a93094680f9c0695591ca42a3a1a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 maintainers/maintainer-list.nix              | 7 -------
 pkgs/by-name/bo/bootstrap-studio/package.nix | 2 +-
 pkgs/by-name/dp/dprint/package.nix           | 1 -
 3 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 48b14d633b6f..73aa0f3381cd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13968,13 +13968,6 @@
     githubId = 788813;
     name = "Bryan Gardiner";
   };
-  khushraj = {
-    email = "khushraj.rathod@gmail.com";
-    github = "khrj";
-    githubId = 44947946;
-    name = "Khushraj Rathod";
-    keys = [ { fingerprint = "1988 3FD8 EA2E B4EC 0A93  1E22 B77B 2A40 E770 2F19"; } ];
-  };
   kiara = {
     name = "kiara";
     email = "cinereal@riseup.net";
diff --git a/pkgs/by-name/bo/bootstrap-studio/package.nix b/pkgs/by-name/bo/bootstrap-studio/package.nix
index 481047cfc55d..2393ea7d82f1 100644
--- a/pkgs/by-name/bo/bootstrap-studio/package.nix
+++ b/pkgs/by-name/bo/bootstrap-studio/package.nix
@@ -30,7 +30,7 @@ appimageTools.wrapType2 {
     description = "Drag-and-drop designer for bootstrap";
     homepage = "https://bootstrapstudio.io/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ khushraj ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 639c2f854596..ba017e05432c 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -92,7 +92,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://dprint.dev";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      khushraj
       kachick
       phanirithvij
     ];
