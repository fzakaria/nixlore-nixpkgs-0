From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] rune-languageserver: add progrm_jarvis to maintainers
Date: Thu, 05 Mar 2026 17:55:51 +0000
Message-ID: <496952.patch.34baf5fe4e9f@nixpkgs.nixlore.dev>
In-Reply-To: <496952@nixpkgs.nixlore.dev>
References: <496952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496952/commits/34baf5fe4e9fa87f791c81564c4ff328ef60df37
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rune-languageserver/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rune-languageserver/package.nix b/pkgs/by-name/ru/rune-languageserver/package.nix
index 5d7cf2d7a205..6a0978f08900 100644
--- a/pkgs/by-name/ru/rune-languageserver/package.nix
+++ b/pkgs/by-name/ru/rune-languageserver/package.nix
@@ -11,7 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.14.1";
 
   src = fetchCrate {
-    inherit (finalAttrs) pname version;
+    pname = "rune-languageserver";
+    inherit (finalAttrs) version;
     hash = "sha256-0b8XGbMQqMolOdQEMjpwHAVI3A4fXemyCowN39qY16A=";
   };
 
@@ -39,7 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.progrm_jarvis ];
     mainProgram = "rune-languageserver";
   };
 })
