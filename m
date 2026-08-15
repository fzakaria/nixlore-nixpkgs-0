From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emscripten: 6.0.5 -> 6.0.6
Date: Sat, 15 Aug 2026 09:45:45 +0000
Message-ID: <552929.patch.5bf2285dd8bb@nixpkgs.nixlore.dev>
In-Reply-To: <552929@nixpkgs.nixlore.dev>
References: <552929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552929/commits/5bf2285dd8bb60cf415947456b71dca8c3521597
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/emscripten/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 28cc69a4cb4d..b7f14eb14e8f 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -22,7 +22,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "emscripten";
-  version = "6.0.5";
+  version = "6.0.6";
 
   llvmEnv = symlinkJoin {
     name = "emscripten-llvm-${version}";
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     name = "emscripten-node-modules-${version}";
     inherit pname version src;
 
-    npmDepsHash = "sha256-iVK19noxfVIduglYPyqWcTN1DABgZKzhU63BuGj5kMM=";
+    npmDepsHash = "sha256-kvWxM0Omq5y6y3vuwFs2Tb2/u9AAwxvmBJWeVhAQagk=";
 
     dontBuild = true;
 
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "emscripten-core";
     repo = "emscripten";
-    hash = "sha256-OhLNKqlWGseAN6Qqes5Iu6B7pQ9w9bJmLhMBFb/Rr68=";
+    hash = "sha256-yb8TcrVQC2Qbpe55+WXnruxTg6bmPX4bTmKPQOYlj54=";
     rev = version;
   };
 
