From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-ske: 1.13.0 -> 1.14.0
Date: Fri, 06 Nov 2026 07:21:30 +0000
Message-ID: <583897.patch.a65cd4d4955c@nixpkgs.nixlore.dev>
In-Reply-To: <583897@nixpkgs.nixlore.dev>
References: <583897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583897/commits/a65cd4d4955c7682341c1f12c48b4f83b10f84cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stackit-ske/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-ske/default.nix b/pkgs/development/python-modules/stackit-ske/default.nix
index 559590f0ea86..3e4cf6d287f7 100644
--- a/pkgs/development/python-modules/stackit-ske/default.nix
+++ b/pkgs/development/python-modules/stackit-ske/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-ske";
-  version = "1.13.0";
+  version = "1.14.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "stackit_ske";
     inherit (finalAttrs) version;
-    hash = "sha256-Bo/i/BVkEDSJWi3VVZY6hDiQ1sygFgywQ0NQ8gX28Eg=";
+    hash = "sha256-3Vol2OoFPeV0hYd8NjMmwuHUlA1/uh6miavqD7AbJ44=";
   };
 
   build-system = [ hatchling ];
