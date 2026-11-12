From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eilmeldung: 1.10.0 -> 1.10.1
Date: Thu, 12 Nov 2026 03:23:37 +0000
Message-ID: <587003.patch.661ceec7eee2@nixpkgs.nixlore.dev>
In-Reply-To: <587003@nixpkgs.nixlore.dev>
References: <587003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587003/commits/661ceec7eee2e73a01e544c5e7aa4525d792bede
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eilmeldung/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
index 6770fff257e4..bfdf9a7b7ce4 100644
--- a/pkgs/by-name/ei/eilmeldung/package.nix
+++ b/pkgs/by-name/ei/eilmeldung/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "eilmeldung";
-  version = "1.10.0";
+  version = "1.10.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "christo-auer";
     repo = "eilmeldung";
     tag = finalAttrs.version;
-    hash = "sha256-xdLNG2dkOOlrZ6Kexw3A5i6ppJmB5cloQ/bIKJaQvGU=";
+    hash = "sha256-JaRw4yFkePxqxD9kvW92dza0k4AVMTgXjORHHZufGyI=";
   };
 
-  cargoHash = "sha256-FolTX7CBaHjJ5MjuoPydXdlPUIvkQldIzcW78CDJIaQ=";
+  cargoHash = "sha256-0DRR92K40q0xVOQYOIrJ020hjmOJ5hkNY3Del62eInc=";
 
   buildInputs = [
     aws-lc
