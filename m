From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-continuwuity: 26.9.4 -> 26.11.0
Date: Mon, 30 Nov 2026 21:53:59 +0000
Message-ID: <595814.patch.fb0015f91fb1@nixpkgs.nixlore.dev>
In-Reply-To: <595814@nixpkgs.nixlore.dev>
References: <595814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595814/commits/fb0015f91fb13085a87863762c0309da1c403959
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e284928e1b5c14dd5979b6ea7a5394d2faddf853)
---
 pkgs/by-name/ma/matrix-continuwuity/package.nix | 6 +++---
 pkgs/by-name/ma/matrix-continuwuity/rocksdb.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
index 4ce47b2adc4b..b878fb3f29fa 100644
--- a/pkgs/by-name/ma/matrix-continuwuity/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity/package.nix
@@ -17,17 +17,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-continuwuity";
-  version = "26.9.4";
+  version = "26.11.0";
 
   src = fetchFromGitea {
     domain = "forgejo.ellis.link";
     owner = "continuwuation";
     repo = "continuwuity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nr3mwlAMafuJAuRI4vY5dTZEXrcd7mdFI1VJXiMapc0=";
+    hash = "sha256-MAPbQ+SKOIgDT7RQAVlhXSxX8/RhoZVs/CIpB9JdbKU=";
   };
 
-  cargoHash = "sha256-7nGl4SQZXheDWifnbIgQGkZtZt2qZCfe+dkFcBPs2vA=";
+  cargoHash = "sha256-PBgDIyDM4kYk/Ni0yoXfN6rxHCBWbRYU+7VyXnmFKhE=";
 
   nativeBuildInputs = [
     pkg-config
diff --git a/pkgs/by-name/ma/matrix-continuwuity/rocksdb.nix b/pkgs/by-name/ma/matrix-continuwuity/rocksdb.nix
index fcdeb4b77076..e021f5c81a45 100644
--- a/pkgs/by-name/ma/matrix-continuwuity/rocksdb.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity/rocksdb.nix
@@ -12,13 +12,13 @@
 }).overrideAttrs
   (
     final: old: {
-      version = "11.1.1";
+      version = "11.12";
       src = fetchFromGitea {
         domain = "forgejo.ellis.link";
         owner = "continuwuation";
         repo = "rocksdb";
-        rev = "3756b2b905e13216d8b56bcc783d814e7b073aff";
-        hash = "sha256-rSv4fr2bf9JJwdodgeuPCuceeh7k97KVxrAOC0wyPQY=";
+        rev = "722fa3219df4169610fda8962221a1ff74026fdb";
+        hash = "sha256-ZuXXp83Hgj0B5v499CNxa9oNQUS/ZKYOAZEhmarUifc=";
       };
 
       patches = [ ];
