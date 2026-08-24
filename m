From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emscripten: 6.0.6 -> 6.0.8
Date: Mon, 24 Aug 2026 14:32:08 +0000
Message-ID: <556090.patch.0331aff42751@nixpkgs.nixlore.dev>
In-Reply-To: <556090@nixpkgs.nixlore.dev>
References: <556090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556090/commits/0331aff427519dfa78117f80ce012854345fbb05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/emscripten/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index b7f14eb14e8f..cf4576b9402f 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -22,7 +22,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "emscripten";
-  version = "6.0.6";
+  version = "6.0.8";
 
   llvmEnv = symlinkJoin {
     name = "emscripten-llvm-${version}";
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "emscripten-core";
     repo = "emscripten";
-    hash = "sha256-yb8TcrVQC2Qbpe55+WXnruxTg6bmPX4bTmKPQOYlj54=";
+    hash = "sha256-e8wPF4VPIkOGXHPVvTPgAjAVn5kLLmigSO4keh48lBI=";
     rev = version;
   };
 
