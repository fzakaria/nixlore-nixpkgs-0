From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-collections: 1.7.3 -> 1.7.5
Date: Tue, 03 Nov 2026 03:21:27 +0000
Message-ID: <582528.patch.91bda3c9b868@nixpkgs.nixlore.dev>
In-Reply-To: <582528@nixpkgs.nixlore.dev>
References: <582528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582528/commits/91bda3c9b86898bab83351b778a7dc5697e815b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-collections/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix
index 2fb8018a879f..3610a1d6ef15 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-collections";
-  version = "1.7.3";
+  version = "1.7.5";
 
   outputs = [
     "out"
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-collections";
     tag = finalAttrs.version;
-    hash = "sha256-2NgjGsOOwo+CZ1s92ftcdts4uk8a9JmP5SLvnmt7c6k=";
+    hash = "sha256-ELQN0pXbIr3HmOB6QvNOas2rMYEYdweKOMOm/tEzLRM=";
   };
 
   postPatch = ''
