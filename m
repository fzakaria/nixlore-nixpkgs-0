From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recon: adjust to changed binary name
Date: Sat, 05 Dec 2026 07:54:58 +0000
Message-ID: <597836.patch.4d707f5ffb76@nixpkgs.nixlore.dev>
In-Reply-To: <597836@nixpkgs.nixlore.dev>
References: <597836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597836/commits/4d707f5ffb7671f3172f2f911ce285c891c89607
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/recon/package.nix b/pkgs/by-name/re/recon/package.nix
index ae4a00d509bb..093f78163816 100644
--- a/pkgs/by-name/re/recon/package.nix
+++ b/pkgs/by-name/re/recon/package.nix
@@ -34,7 +34,7 @@ flutter347.buildFlutterApplication (finalAttrs: {
     (makeDesktopItem {
       name = "recon";
       icon = "recon";
-      exec = "recon %u";
+      exec = "ReCon %u";
       terminal = false;
       desktopName = "Recon";
       comment = "Contacts app for Resonite, built with flutter";
@@ -45,7 +45,7 @@ flutter347.buildFlutterApplication (finalAttrs: {
   meta = {
     description = "Contacts app for Resonite, built with flutter";
     homepage = "https://github.com/Nutcake/Recon";
-    mainProgram = "recon";
+    mainProgram = "ReCon";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ bddvlpr ];
