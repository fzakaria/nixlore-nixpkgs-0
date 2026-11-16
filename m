From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] granian: 2.8.7 -> 2.8.8
Date: Mon, 16 Nov 2026 23:42:54 +0000
Message-ID: <589236.patch.4d1e9f4b54a9@nixpkgs.nixlore.dev>
In-Reply-To: <589236@nixpkgs.nixlore.dev>
References: <589236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589236/commits/4d1e9f4b54a98333d4932bf16185ee5229031458
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/emmett-framework/granian/releases/tag/v2.8.8
---
 pkgs/development/python-modules/granian/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index d4a6931e9237..7a921182d27d 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "granian";
-  version = "2.8.7";
+  version = "2.8.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emmett-framework";
     repo = "granian";
     tag = "v${version}";
-    hash = "sha256-Vddr+n5lRVeBiXHxLlTgITz8oEp7T+Wv4yj8kmx8K30=";
+    hash = "sha256-dIm8b5LMIb5H2mTzSV/xa497R78GaHrLn9NhgBLwAps=";
   };
 
   # Granian forces a custom allocator for all the things it runs,
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "granian";
     inherit version src;
-    hash = "sha256-DGL/U5Oxp16bMe5tYBfplb+xd5H4vrgKsEoTBeDsW10=";
+    hash = "sha256-Ykymd9cGOZ5P/5exdIiOehXLP3jB/BEFu21uZ17sqAA=";
   };
 
   nativeBuildInputs = with rustPlatform; [
