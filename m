From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] casadi: 3.7.1 -> 3.7.2
Date: Tue, 30 Sep 2025 17:16:56 +0000
Message-ID: <447543.patch.141759de4ebc@nixpkgs.nixlore.dev>
In-Reply-To: <447543@nixpkgs.nixlore.dev>
References: <447543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447543/commits/141759de4ebcbde592d6de1cbff33d2419ac1e7e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/casadi/casadi/compare/3.7.1...3.7.2

Changelog: https://github.com/casadi/casadi/releases/tag/3.7.2
---
 pkgs/by-name/ca/casadi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/casadi/package.nix b/pkgs/by-name/ca/casadi/package.nix
index bd8e2ce0dea4..73df0e0d930b 100644
--- a/pkgs/by-name/ca/casadi/package.nix
+++ b/pkgs/by-name/ca/casadi/package.nix
@@ -38,13 +38,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "casadi";
-  version = "3.7.1";
+  version = "3.7.2";
 
   src = fetchFromGitHub {
     owner = "casadi";
     repo = "casadi";
     tag = finalAttrs.version;
-    hash = "sha256-554ZN+GfkGHN0cthsb/fPWdo+U2IqLz4q+x60SxRAfk=";
+    hash = "sha256-I6CYtKVvE67NSYH/JGJFP5wHhm1xACctz7uTwOFFihA=";
   };
 
   patches = [
@@ -177,7 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WITH_DSDP" true)
     # "clang_compiler.cpp has basically been abandonded for several years", ref.
     # https://github.com/casadi/casadi/issues/4225#issuecomment-3352552113
-    (lib.cmakeBool "WITH_CLANG" false) 
+    (lib.cmakeBool "WITH_CLANG" false)
     (lib.cmakeBool "WITH_LAPACK" true)
     (lib.cmakeBool "WITH_QPOASES" true)
     (lib.cmakeBool "WITH_BLOCKSQP" true)
