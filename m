From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kingfisher: 2.18.0 -> 2.19.0
Date: Mon, 16 Nov 2026 21:24:25 +0000
Message-ID: <589180.patch.e7e381308db6@nixpkgs.nixlore.dev>
In-Reply-To: <589180@nixpkgs.nixlore.dev>
References: <589180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589180/commits/e7e381308db6cabec888a8d97388426ec1846bf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kingfisher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kingfisher/package.nix b/pkgs/by-name/ki/kingfisher/package.nix
index eac113925187..178113ca24e6 100644
--- a/pkgs/by-name/ki/kingfisher/package.nix
+++ b/pkgs/by-name/ki/kingfisher/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kingfisher";
-  version = "2.18.0";
+  version = "2.19.0";
 
   __structuredAttrs = true;
 
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mongodb";
     repo = "kingfisher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZsQre0RvUVnD1PX4KQw0Wb35Z1KqG1O+1nOSryA4dPg=";
+    hash = "sha256-QyzE6fj/OwdQ0MUYKGM8hvF4VZK3NIt8kv9V2q5Vlcs=";
   };
 
-  cargoHash = "sha256-F/R6/aFYfBKe85Xb31cyRIdLaf8zsGCoUxvG+NG1FJk=";
+  cargoHash = "sha256-r4wtCOz2CMpuDeXk64zJjjex3MzjJfDL2XjAUzruFHQ=";
 
   nativeBuildInputs = [
     cmake
