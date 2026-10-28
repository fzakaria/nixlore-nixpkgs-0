From: "Daniel Trnka" <daniel.trnka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] part-db: 2.13.1 -> 2.20.4
Date: Wed, 28 Oct 2026 17:15:46 +0000
Message-ID: <580141.patch.bdfc6461886e@nixpkgs.nixlore.dev>
In-Reply-To: <580141@nixpkgs.nixlore.dev>
References: <580141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580141/commits/bdfc6461886e2d0caa56fd8d78c931df4188c6ec
X-GitHub-Login: trnila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/part-db/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/part-db/package.nix b/pkgs/by-name/pa/part-db/package.nix
index 97ebbbb87e4b..de30ff6b5ece 100644
--- a/pkgs/by-name/pa/part-db/package.nix
+++ b/pkgs/by-name/pa/part-db/package.nix
@@ -16,7 +16,7 @@
 }:
 let
   pname = "part-db";
-  version = "2.13.1";
+  version = "2.20.4";
 
   srcWithVendor = php.buildComposerProject2 {
     inherit pname version;
@@ -25,7 +25,7 @@ let
       owner = "Part-DB";
       repo = "Part-DB-server";
       tag = "v${version}";
-      hash = "sha256-j7Kj03RxbrRoHJ4kFeZo1VmeHT3YucY4Zxog93+5Q38=";
+      hash = "sha256-jy78fZPXIoXHTrN3a17GOfEjGlzks0c5sSDYBK+NJ14=";
     };
 
     php = php.buildEnv {
@@ -38,7 +38,7 @@ let
       );
     };
 
-    vendorHash = "sha256-ZYo0gNsR9liMWWjHZGGf/XFNZJBnBrVVLf7WVhN/pY4=";
+    vendorHash = "sha256-k6qQZ7SnqeS0LkZBLS3SllXhLGXeI9bf+hdJjr5+5y8=";
 
     # Upstream composer.json file is missing the description field
     composerStrictValidation = false;
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-xdRMAOmGQFPuej/8A88edH23jL/3K8igx0BB7Z78sjM=";
+    hash = "sha256-z0bwuL9FwqE5kDRdBh12yofhQ3eaMX0HrLxlK6xQIVc=";
   };
 
   nativeBuildInputs = [
