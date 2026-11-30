From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-continuwuity_latest: 26.9.4 -> 26.11.0
Date: Mon, 30 Nov 2026 20:18:55 +0000
Message-ID: <595776.patch.1eaee7c1312f@nixpkgs.nixlore.dev>
In-Reply-To: <595776@nixpkgs.nixlore.dev>
References: <595776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595776/commits/1eaee7c1312f001005c61adc2fc5048cd753666a
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: not in unstable
---
 pkgs/by-name/ma/matrix-continuwuity_latest/package.nix | 6 +++---
 pkgs/by-name/ma/matrix-continuwuity_latest/rocksdb.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix b/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
index a4b99e95ebaf..a5326db53e0b 100644
--- a/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-continuwuity";
-  version = "26.9.4";
+  version = "26.11.0";
 
   __structuredAttrs = true;
 
@@ -26,10 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
diff --git a/pkgs/by-name/ma/matrix-continuwuity_latest/rocksdb.nix b/pkgs/by-name/ma/matrix-continuwuity_latest/rocksdb.nix
index fcdeb4b77076..e021f5c81a45 100644
--- a/pkgs/by-name/ma/matrix-continuwuity_latest/rocksdb.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity_latest/rocksdb.nix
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
