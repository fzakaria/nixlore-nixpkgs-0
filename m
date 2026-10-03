From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sview: fix license
Date: Sat, 03 Oct 2026 19:58:32 +0000
Message-ID: <569948.patch.090f7f08d0ff@nixpkgs.nixlore.dev>
In-Reply-To: <569948@nixpkgs.nixlore.dev>
References: <569948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569948/commits/090f7f08d0ff81bedfdfe0b4e00e10e69cc68394
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/sv/sview/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
index 40db919232f5..8d5ed171bb3c 100644
--- a/pkgs/by-name/sv/sview/package.nix
+++ b/pkgs/by-name/sv/sview/package.nix
@@ -92,11 +92,14 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Viewer for 3D stereoscopic videos and images";
     homepage = "https://www.sview.ru/en/";
-    license = with lib.licenses; [
-      cc-by-40
-      gpl3Only
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        cc-by-40
+        mit
+        gpl3Only
+        asl20
+      ];
     maintainers = with lib.maintainers; [ mx2uller ];
     mainProgram = "sView";
     platforms = lib.platforms.linux;
