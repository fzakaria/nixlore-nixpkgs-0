From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] granian: 2.8.4 -> 2.8.7
Date: Sat, 31 Oct 2026 20:30:13 +0000
Message-ID: <581520.patch.bb9066f8c2ac@nixpkgs.nixlore.dev>
In-Reply-To: <581520@nixpkgs.nixlore.dev>
References: <581520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581520/commits/bb9066f8c2acf197309a2d0c973ce8ebe3c526a6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/emmett-framework/granian/releases/tag/v2.8.7
---
 pkgs/development/python-modules/granian/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 2a1b0745899b..d4a6931e9237 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "granian";
-  version = "2.8.4";
+  version = "2.8.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emmett-framework";
     repo = "granian";
     tag = "v${version}";
-    hash = "sha256-5Op0WgE2fobetMu7jZsV88bBlU9+5SOzGhBYoPFArmo=";
+    hash = "sha256-Vddr+n5lRVeBiXHxLlTgITz8oEp7T+Wv4yj8kmx8K30=";
   };
 
   # Granian forces a custom allocator for all the things it runs,
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "granian";
     inherit version src;
-    hash = "sha256-xmXvssOrsrYSazqH6fVH3baGpFH9cqTEUiARmYJoafs=";
+    hash = "sha256-DGL/U5Oxp16bMe5tYBfplb+xd5H4vrgKsEoTBeDsW10=";
   };
 
   nativeBuildInputs = with rustPlatform; [
