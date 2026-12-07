From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensaml-cpp: 3.3.1 -> 3.3.2
Date: Mon, 07 Dec 2026 20:50:57 +0000
Message-ID: <598923.patch.34279d08c2a8@nixpkgs.nixlore.dev>
In-Reply-To: <598923@nixpkgs.nixlore.dev>
References: <598923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598923/commits/34279d08c2a80aca3d9b75e524e0f69a737e8610
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7238ac30272027a23a2da0d3dd174bc42eacf736)
---
 pkgs/by-name/op/opensaml-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opensaml-cpp/package.nix b/pkgs/by-name/op/opensaml-cpp/package.nix
index eb0d2d3e301a..ab9aeea3115f 100644
--- a/pkgs/by-name/op/opensaml-cpp/package.nix
+++ b/pkgs/by-name/op/opensaml-cpp/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opensaml-cpp";
-  version = "3.3.1";
+  version = "3.3.2";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Shibboleth";
     repo = "cpp-opensaml";
     tag = finalAttrs.version;
-    hash = "sha256-/9ba1/fBc1pVleGswb/UBs6bcnu1oEUb+tu+5NN9IJM=";
+    hash = "sha256-dKMsTABnB6LBuJN9cI4ZtEcsD9PYFXDl5eieu1MixJ4=";
   };
 
   buildInputs = [
