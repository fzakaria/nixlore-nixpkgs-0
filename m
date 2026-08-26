From: "maouai233" <maouai233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] realvnc-vnc-viewer: 7.15.1 -> 8.5.0
Date: Wed, 26 Aug 2026 15:44:53 +0000
Message-ID: <556768.patch.01a84b4cc9ae@nixpkgs.nixlore.dev>
In-Reply-To: <556768@nixpkgs.nixlore.dev>
References: <556768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556768/commits/01a84b4cc9aef4cc844f75c6f9097a71154254e1
X-GitHub-Login: ljQAQ233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/realvnc-vnc-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/package.nix b/pkgs/by-name/re/realvnc-vnc-viewer/package.nix
index 66adad778a2f..11001526837a 100644
--- a/pkgs/by-name/re/realvnc-vnc-viewer/package.nix
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/package.nix
@@ -5,7 +5,7 @@
 }:
 let
   pname = "realvnc-vnc-viewer";
-  version = "7.15.1";
+  version = "8.5.0";
 
   meta = {
     description = "VNC remote desktop client software by RealVNC";
@@ -21,7 +21,7 @@ let
       onedragon
     ];
     platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
-    mainProgram = "vncviewer";
+    mainProgram = "realvnc-vnc-viewer";
   };
 in
 if stdenv.hostPlatform.isDarwin then
