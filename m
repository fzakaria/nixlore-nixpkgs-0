From: "Martin Becze" <martin@becze.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reitti: 5.0.1 -> 5.6.1
Date: Mon, 04 May 2026 11:12:42 +0000
Message-ID: <516461.patch.6ef9739ba8b5@nixpkgs.nixlore.dev>
In-Reply-To: <516461@nixpkgs.nixlore.dev>
References: <516461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516461/commits/6ef9739ba8b5fb400913d491301fbc5a96f0d9cb
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reitti/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reitti/package.nix b/pkgs/by-name/re/reitti/package.nix
index ab00c5aca811..394edc08eab3 100644
--- a/pkgs/by-name/re/reitti/package.nix
+++ b/pkgs/by-name/re/reitti/package.nix
@@ -31,7 +31,7 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "reitti";
-  version = "5.0.1";
+  version = "5.6.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -39,10 +39,10 @@ maven.buildMavenPackage rec {
     owner = "dedicatedcode";
     repo = "reitti";
     tag = "v${version}";
-    hash = "sha256-+4J9us+8JhIAkE0bWQvo3X3PHVw6wq6h4Jewjrce/Zc=";
+    hash = "sha256-kV5AtbwV0gM+AUHhp0/Ccr2QLIFYNyk0t2sDnN3Lo+A=";
   };
 
-  mvnHash = "sha256-OZ0bDfWRHsZzB0IEmORb48frFBKNpoiT5/HDARXj8iQ=";
+  mvnHash = "sha256-3RDxMxDJtdypIYNGdnOS6TxQqxUo/otNbAYC0EHRXj4=";
   mvnJdk = openjdk25;
 
   mvnFlags = "-Dmaven.test.skip=true -DskipTests -Dmaven.gitcommitid.skip=true";
