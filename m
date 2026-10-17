From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.choreographer: 1.2.0 -> 1.4.0
Date: Sat, 17 Oct 2026 20:33:58 +0000
Message-ID: <575385.patch.f00e8e88a7d0@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385/commits/f00e8e88a7d004099467f93086274fbc2165f51c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/plotly/choreographer/releases/tag/v1.4.0
---
 pkgs/development/python-modules/choreographer/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/choreographer/default.nix b/pkgs/development/python-modules/choreographer/default.nix
index 27aa59c8bfaf..ab80bc91370b 100644
--- a/pkgs/development/python-modules/choreographer/default.nix
+++ b/pkgs/development/python-modules/choreographer/default.nix
@@ -8,19 +8,20 @@
 
   # dependencies
   logistro,
+  platformdirs,
   simplejson,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "choreographer";
-  version = "1.2.1";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plotly";
     repo = "choreographer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WjAE3UlUCiXK5DxwmZvehQQaoJRkgEE8rNJQdAyOM4Q=";
+    hash = "sha256-CGIH3tkRX9wheZeUXA+eW4yS8Lmee6W/R0pfJySpKHQ=";
   };
 
   postPatch = ''
@@ -35,6 +36,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     logistro
+    platformdirs
     simplejson
   ];
 
