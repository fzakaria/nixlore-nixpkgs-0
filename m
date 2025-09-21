From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mountain-duck: add maintainer iedame
Date: Sun, 21 Sep 2025 20:49:30 +0000
Message-ID: <445059.patch.4fe5373e965a@nixpkgs.nixlore.dev>
In-Reply-To: <445059@nixpkgs.nixlore.dev>
References: <445059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445059/commits/4fe5373e965a77a0ff5694e48ce50f0eb29404dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e967823e58b557813e4c16efa470dbb716e2e1c7)
---
 pkgs/by-name/mo/mountain-duck/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mountain-duck/package.nix b/pkgs/by-name/mo/mountain-duck/package.nix
index 9af87b4c4ad3..903147d09706 100644
--- a/pkgs/by-name/mo/mountain-duck/package.nix
+++ b/pkgs/by-name/mo/mountain-duck/package.nix
@@ -30,7 +30,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://mountainduck.io";
     license = licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ emilytrau ];
+    maintainers = with maintainers; [
+      emilytrau
+      iedame
+    ];
     platforms = platforms.darwin;
   };
 })
