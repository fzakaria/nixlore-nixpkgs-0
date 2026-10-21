From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slang-server: 0.3.0 -> 0.3.1
Date: Wed, 21 Oct 2026 05:28:08 +0000
Message-ID: <576694.patch.cb5a3f867371@nixpkgs.nixlore.dev>
In-Reply-To: <576694@nixpkgs.nixlore.dev>
References: <576694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576694/commits/cb5a3f8673718693a829b8cea4dce4ae7a9acd00
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slang-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slang-server/package.nix b/pkgs/by-name/sl/slang-server/package.nix
index 9ab2a7a07e0d..1b0d56c13168 100644
--- a/pkgs/by-name/sl/slang-server/package.nix
+++ b/pkgs/by-name/sl/slang-server/package.nix
@@ -25,7 +25,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "slang-server";
-  version = "0.3.0";
+  version = "0.3.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # slang-server vendors its dependencies via submodules
     fetchSubmodules = true;
-    hash = "sha256-dXoZnlU0iuexMswvevQ+0554y0G342W1otzBN8pxVac=";
+    hash = "sha256-oq7Wt1+j3rOYZfM0Fw5+EAvOA7fVGVbWVB9XXyiOqX4=";
   };
 
   nativeBuildInputs = [
