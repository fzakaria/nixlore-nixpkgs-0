From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscadPackages.bosl2: 2.0.787 -> 2.0.788
Date: Wed, 02 Dec 2026 11:08:21 +0000
Message-ID: <596556.patch.6305a9849d72@nixpkgs.nixlore.dev>
In-Reply-To: <596556@nixpkgs.nixlore.dev>
References: <596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596556/commits/6305a9849d7201240c059a835df4a478c5707ac5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/openscad-packages/bosl2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/openscad-packages/bosl2/default.nix b/pkgs/development/openscad-packages/bosl2/default.nix
index 8f46b4897af5..01d416e76865 100644
--- a/pkgs/development/openscad-packages/bosl2/default.nix
+++ b/pkgs/development/openscad-packages/bosl2/default.nix
@@ -9,7 +9,7 @@
 
 buildOpenSCADPackage (finalAttrs: {
   pname = "bosl2";
-  version = "2.0.787";
+  version = "2.0.788";
   libName = "BOSL2";
 
   installTargets = [ "*.scad" ];
@@ -18,7 +18,7 @@ buildOpenSCADPackage (finalAttrs: {
     owner = "BelfrySCAD";
     repo = "BOSL2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-urKvBxfpPmIOL2dNdqYdWyvE8dVQurEqzx1W/6Axjkg=";
+    hash = "sha256-NuT9Q/ADd8uYdm3IJz4aSmwWVTr5mDV/s4eV+Hp6jRM=";
   };
 
   passthru = {
