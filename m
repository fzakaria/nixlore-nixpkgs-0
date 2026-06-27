From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gose: 0.11.4 -> 0.11.10
Date: Sat, 27 Jun 2026 08:30:13 +0000
Message-ID: <535939.patch.36f77b44ad26@nixpkgs.nixlore.dev>
In-Reply-To: <535939@nixpkgs.nixlore.dev>
References: <535939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535939/commits/36f77b44ad26a8cc1921cf791eafe019ca14512b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gose/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gose/package.nix b/pkgs/by-name/go/gose/package.nix
index 969ae059488c..8c8779b6ea46 100644
--- a/pkgs/by-name/go/gose/package.nix
+++ b/pkgs/by-name/go/gose/package.nix
@@ -7,13 +7,13 @@
   lib,
 }:
 let
-  version = "0.11.4";
+  version = "0.11.10";
 
   src = fetchFromCodeberg {
     repo = "gose";
     owner = "stv0g";
     tag = "v${version}";
-    hash = "sha256-T6PD6MI1IOAgtPOJuPSZp4te9BokKfj+TZHLRqt2FCo=";
+    hash = "sha256-IlDPUM+n5B2v0K7vIsWZuoLt+PdAzGM+aV6uLri7NxQ=";
   };
 
   frontend = buildNpmPackage {
@@ -37,7 +37,7 @@ buildGoModule {
   inherit version;
   inherit src;
 
-  vendorHash = "sha256-PTu4OzVjGVExuNDsK01p3/gAwNhDZbPewhI476m5i/M=";
+  vendorHash = "sha256-GgkHdeZUIaQH0dyVqgoBZ80qpL4zfg7paivOw/2Uw7Y=";
 
   env.CGO_ENABLED = 0;
 
@@ -70,7 +70,7 @@ buildGoModule {
 
   meta = {
     description = "Modern and scalable file-uploader focusing on scalability and simplicity";
-    homepage = "https://github.com/stv0g/gose";
+    homepage = "https://codeberg.org/stv0g/gose";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ stv0g ];
     mainProgram = "gose";
