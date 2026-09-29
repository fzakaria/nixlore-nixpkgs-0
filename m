From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-collections: 1.6.0 -> 1.7.3
Date: Tue, 29 Sep 2026 07:34:43 +0000
Message-ID: <568167.patch.6daf4856e80c@nixpkgs.nixlore.dev>
In-Reply-To: <568167@nixpkgs.nixlore.dev>
References: <568167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568167/commits/6daf4856e80ca62adf9b469ca1938d7ac270d412
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-collections/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix
index 2457bd35eb4b..2fb8018a879f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-collections";
-  version = "1.6.0";
+  version = "1.7.3";
 
   outputs = [
     "out"
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-collections";
     tag = finalAttrs.version;
-    hash = "sha256-oLYfOxB4CGH5tTkNOi0IX3iHTO64YBoaFyu+/1I5HNE=";
+    hash = "sha256-2NgjGsOOwo+CZ1s92ftcdts4uk8a9JmP5SLvnmt7c6k=";
   };
 
   postPatch = ''
