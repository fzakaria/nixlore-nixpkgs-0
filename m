From: "Daniel Trnka" <daniel.trnka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] part-db: 2.20.4 -> 2.21.2
Date: Sat, 28 Nov 2026 12:02:26 +0000
Message-ID: <594551.patch.6099cb1363ba@nixpkgs.nixlore.dev>
In-Reply-To: <594551@nixpkgs.nixlore.dev>
References: <594551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594551/commits/6099cb1363baaeabe52eb53c16c97553dfca4df4
X-GitHub-Login: trnila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/part-db/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/part-db/package.nix b/pkgs/by-name/pa/part-db/package.nix
index de30ff6b5ece..ef58d1bf4718 100644
--- a/pkgs/by-name/pa/part-db/package.nix
+++ b/pkgs/by-name/pa/part-db/package.nix
@@ -16,7 +16,7 @@
 }:
 let
   pname = "part-db";
-  version = "2.20.4";
+  version = "2.21.2";
 
   srcWithVendor = php.buildComposerProject2 {
     inherit pname version;
@@ -25,7 +25,7 @@ let
       owner = "Part-DB";
       repo = "Part-DB-server";
       tag = "v${version}";
-      hash = "sha256-jy78fZPXIoXHTrN3a17GOfEjGlzks0c5sSDYBK+NJ14=";
+      hash = "sha256-9kZcqsxQzLUSaCWKub0SKjUYQedLsRzL+9+vNQZ27rY=";
     };
 
     php = php.buildEnv {
@@ -38,7 +38,7 @@ let
       );
     };
 
-    vendorHash = "sha256-k6qQZ7SnqeS0LkZBLS3SllXhLGXeI9bf+hdJjr5+5y8=";
+    vendorHash = "sha256-iRDEy+509opV9UERuygnrlvotsXr5vTkZaUi+aaGbA4=";
 
     # Upstream composer.json file is missing the description field
     composerStrictValidation = false;
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-z0bwuL9FwqE5kDRdBh12yofhQ3eaMX0HrLxlK6xQIVc=";
+    hash = "sha256-oJwzGrT8czSVpX+8VUFUD4P9r5Udg5Fqr5QWj8AWnDQ=";
   };
 
   nativeBuildInputs = [
