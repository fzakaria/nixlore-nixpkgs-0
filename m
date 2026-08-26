From: =?utf-8?q?Johannes_M=C3=BCller?= <straightshoota@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ameba: 1.6.4 -> 1.7.0
Date: Wed, 26 Aug 2026 17:04:05 +0000
Message-ID: <556782.patch.c834d5032aca@nixpkgs.nixlore.dev>
In-Reply-To: <556782@nixpkgs.nixlore.dev>
References: <556782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556782/commits/c834d5032acace7e496ed94f399175f5ec7ff778
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/ameba/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/am/ameba/package.nix b/pkgs/by-name/am/ameba/package.nix
index 429e0ef8a062..dc328869b896 100644
--- a/pkgs/by-name/am/ameba/package.nix
+++ b/pkgs/by-name/am/ameba/package.nix
@@ -1,21 +1,21 @@
 {
   lib,
   fetchFromGitHub,
-  crystal_1_17,
+  crystal_1_19,
   coreutils,
 }:
 let
-  crystal = crystal_1_17;
+  crystal = crystal_1_19;
 in
 crystal.buildCrystalPackage rec {
   pname = "ameba";
-  version = "1.6.4";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "crystal-ameba";
     repo = "ameba";
     tag = "v${version}";
-    hash = "sha256-2gEwgXjB6zcJQAdUGQfZFe8WcqT5fyb8Qbxk0qwn+c8=";
+    hash = "sha256-P2XirYKxq3Y6cjK5O013fPzag9uWR9jdetlLxX70ji4=";
   };
 
   format = "make";
@@ -24,7 +24,7 @@ crystal.buildCrystalPackage rec {
   meta = {
     description = "Static code analysis tool for Crystal";
     mainProgram = "ameba";
-    homepage = "https://crystal-ameba.github.io";
+    homepage = "https://crystal-ameba.org";
     changelog = "https://github.com/crystal-ameba/ameba/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = [ ];
