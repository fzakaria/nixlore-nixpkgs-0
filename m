From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscadPackages.bosl2: 2.0.755 -> 2.0.779
Date: Sat, 26 Sep 2026 00:13:26 +0000
Message-ID: <567007.patch.0e828b95133d@nixpkgs.nixlore.dev>
In-Reply-To: <567007@nixpkgs.nixlore.dev>
References: <567007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567007/commits/0e828b95133dc3e05c9a273e3785c2afb1974653
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/openscad-packages/bosl2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/openscad-packages/bosl2/default.nix b/pkgs/development/openscad-packages/bosl2/default.nix
index ca0b52ef0a79..602b4f5b7d0b 100644
--- a/pkgs/development/openscad-packages/bosl2/default.nix
+++ b/pkgs/development/openscad-packages/bosl2/default.nix
@@ -9,7 +9,7 @@
 
 buildOpenSCADPackage (finalAttrs: {
   pname = "bosl2";
-  version = "2.0.755";
+  version = "2.0.779";
   libName = "BOSL2";
 
   installTargets = [ "*.scad" ];
@@ -18,7 +18,7 @@ buildOpenSCADPackage (finalAttrs: {
     owner = "BelfrySCAD";
     repo = "BOSL2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4LlMyXBXtSoy1FTAE9j7gmApDHYgtZZh/XnkzGUG2DE=";
+    hash = "sha256-b2MWqKYiqjaaG/u6dcUpVszfGlASZ/04+qlVP9W5Swc=";
   };
 
   passthru = {
