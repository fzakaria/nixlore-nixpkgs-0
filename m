From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyan-skillfish-governor-smu: 0.4.14 -> 0.4.15
Date: Thu, 05 Nov 2026 22:14:36 +0000
Message-ID: <583800.patch.cfdb68384c29@nixpkgs.nixlore.dev>
In-Reply-To: <583800@nixpkgs.nixlore.dev>
References: <583800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583800/commits/cfdb68384c2942945644997c998db4cf4f11e7de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyan-skillfish-governor-smu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyan-skillfish-governor-smu/package.nix b/pkgs/by-name/cy/cyan-skillfish-governor-smu/package.nix
index 3acb462b7f89..05a2672db0c7 100644
--- a/pkgs/by-name/cy/cyan-skillfish-governor-smu/package.nix
+++ b/pkgs/by-name/cy/cyan-skillfish-governor-smu/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cyan-skillfish-governor-smu";
-  version = "0.4.14";
+  version = "0.4.15";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "filippor";
     repo = "cyan-skillfish-governor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9MLUtRVefOr4omMcW9QC3sYV+amPCyBgm6dmlJo9/bo=";
+    hash = "sha256-nt6M1rWv9eOC7ic3kcR3clggBZt3A37oCpk5q8Xban8=";
   };
 
   cargoHash = "sha256-zlAVGLGnub2Gc0Bkzb5GU9NBAJ2YWLhIG8JOa+1wHx8=";
