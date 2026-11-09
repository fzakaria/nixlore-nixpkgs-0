From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kingfisher: 2.16.0 -> 2.18.0
Date: Mon, 09 Nov 2026 09:27:41 +0000
Message-ID: <585328.patch.194f02d92d6d@nixpkgs.nixlore.dev>
In-Reply-To: <585328@nixpkgs.nixlore.dev>
References: <585328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585328/commits/194f02d92d6d81100613cfd5b96d016eb79352ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mongodb/kingfisher/compare/v2.16.0...v2.18.0

Changelog: https://github.com/mongodb/kingfisher/blob/v2.18.0/CHANGELOG.md
---
 pkgs/by-name/ki/kingfisher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kingfisher/package.nix b/pkgs/by-name/ki/kingfisher/package.nix
index b4913d95c044..eac113925187 100644
--- a/pkgs/by-name/ki/kingfisher/package.nix
+++ b/pkgs/by-name/ki/kingfisher/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kingfisher";
-  version = "2.16.0";
+  version = "2.18.0";
 
   __structuredAttrs = true;
 
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mongodb";
     repo = "kingfisher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SWkoeu8HlAKxVYiheLPrzPqs5T1wdVR2xtTtNm8SDzU=";
+    hash = "sha256-ZsQre0RvUVnD1PX4KQw0Wb35Z1KqG1O+1nOSryA4dPg=";
   };
 
-  cargoHash = "sha256-BlurVxShWjaVnmT4BJypxMsXMjmqVEyL6T3NtnBJFrU=";
+  cargoHash = "sha256-F/R6/aFYfBKe85Xb31cyRIdLaf8zsGCoUxvG+NG1FJk=";
 
   nativeBuildInputs = [
     cmake
