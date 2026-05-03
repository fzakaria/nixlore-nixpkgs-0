From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smatch: 1.74 -> 1.75
Date: Sun, 03 May 2026 00:36:39 +0000
Message-ID: <516003.patch.68e47aaead89@nixpkgs.nixlore.dev>
In-Reply-To: <516003@nixpkgs.nixlore.dev>
References: <516003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516003/commits/68e47aaead8978d1eb7fbe0fae43e30c86c1983d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smatch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smatch/package.nix b/pkgs/by-name/sm/smatch/package.nix
index 9ebdcc4f0005..c732b2b5c9c6 100644
--- a/pkgs/by-name/sm/smatch/package.nix
+++ b/pkgs/by-name/sm/smatch/package.nix
@@ -13,7 +13,7 @@
   buildc2xml ? false,
 }:
 let
-  version = "1.74";
+  version = "1.75";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smatch";
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "error27";
     repo = "smatch";
     tag = finalAttrs.version;
-    hash = "sha256-LZdTwoTbNj/YE8o5xQ7MclkULJI3NTeeR38BsAtsI/4=";
+    hash = "sha256-sku4mOOniG1EN5H1pkTWhL1j5660VZhZesoQeR6ZvhI=";
   };
 
   patches = [
