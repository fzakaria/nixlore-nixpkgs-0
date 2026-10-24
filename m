From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtm: 2026.10.05 -> 2026.10.12
Date: Sat, 24 Oct 2026 01:22:45 +0000
Message-ID: <578119.patch.d2c28ef5b13f@nixpkgs.nixlore.dev>
In-Reply-To: <578119@nixpkgs.nixlore.dev>
References: <578119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578119/commits/d2c28ef5b13f791188cd859821122a6c5be85d6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vt/vtm/package.nix b/pkgs/by-name/vt/vtm/package.nix
index 2ba626a4657e..6dbf1a27c2f8 100644
--- a/pkgs/by-name/vt/vtm/package.nix
+++ b/pkgs/by-name/vt/vtm/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vtm";
-  version = "2026.10.05";
+  version = "2026.10.12";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "directvt";
     repo = "vtm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SQL3fBA7/PcHFt603y3f/q0wzhD+0VynTouOuNMrCM4=";
+    hash = "sha256-5iarTge0IZkO8IuwgtwU+v7CmNJTsJ+/9T6BXRkV3hU=";
   };
 
   nativeBuildInputs = [
