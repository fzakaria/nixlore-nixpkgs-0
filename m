From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slang-server: 0.2.10 -> 0.3.0
Date: Thu, 10 Sep 2026 02:59:43 +0000
Message-ID: <561788.patch.de6b0588015c@nixpkgs.nixlore.dev>
In-Reply-To: <561788@nixpkgs.nixlore.dev>
References: <561788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561788/commits/de6b0588015cc91fb9d81d794203fd0f4f7bfa4e
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slang-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slang-server/package.nix b/pkgs/by-name/sl/slang-server/package.nix
index 7a0cec877e9d..9ab2a7a07e0d 100644
--- a/pkgs/by-name/sl/slang-server/package.nix
+++ b/pkgs/by-name/sl/slang-server/package.nix
@@ -25,7 +25,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "slang-server";
-  version = "0.2.10";
+  version = "0.3.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # slang-server vendors its dependencies via submodules
     fetchSubmodules = true;
-    hash = "sha256-hyKiEtUpLkXYbwh9KKDc26EgZbC1bvf0hV5tM8p5vVU=";
+    hash = "sha256-dXoZnlU0iuexMswvevQ+0554y0G342W1otzBN8pxVac=";
   };
 
   nativeBuildInputs = [
