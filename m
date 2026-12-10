From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cups: add kafu-densha to maintainers
Date: Thu, 10 Dec 2026 22:29:59 +0000
Message-ID: <600532.patch.c05935c35d07@nixpkgs.nixlore.dev>
In-Reply-To: <600532@nixpkgs.nixlore.dev>
References: <600532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600532/commits/c05935c35d0780323306795b8e36517c68b0242e
X-GitHub-Login: kafu-densha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2abc4c13627745729ec51105a40c6446d13a12e9)
---
 pkgs/by-name/cu/cups/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 5edd554325a1..aa2d9dd477bf 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -193,7 +193,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Standards-based printing system for UNIX";
     changelog = "https://github.com/OpenPrinting/cups/blob/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      kafu-densha
+    ];
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "cups" ];
   };
