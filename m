From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onvif-python: 0.4.4 -> 0.4.7
Date: Fri, 23 Oct 2026 20:15:34 +0000
Message-ID: <578026.patch.e868335a1f22@nixpkgs.nixlore.dev>
In-Reply-To: <578026@nixpkgs.nixlore.dev>
References: <578026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578026/commits/e868335a1f226a9d2704fa641a7f3bfae862caa1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nirsimetri/onvif-python/compare/v0.4.4...v0.4.7

Changelog: https://github.com/nirsimetri/onvif-python/releases/tag/v0.4.7
---
 pkgs/development/python-modules/onvif-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-python/default.nix b/pkgs/development/python-modules/onvif-python/default.nix
index 85a4ee054911..87c54160823a 100644
--- a/pkgs/development/python-modules/onvif-python/default.nix
+++ b/pkgs/development/python-modules/onvif-python/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onvif-python";
-  version = "0.4.4";
+  version = "0.4.7";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "nirsimetri";
     repo = "onvif-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aIsne8iHgCCKnPnB0eBOpxddyrtD0EME6GiMREbX0Ho=";
+    hash = "sha256-srLi8RzEqbV2Qre78d2QvGXXaqzuirhBOAT0wJkPzZE=";
   };
 
   postPatch = ''
