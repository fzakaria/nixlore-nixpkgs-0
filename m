From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.credsweeper: 1.19.5 -> 1.19.6
Date: Fri, 06 Nov 2026 08:29:55 +0000
Message-ID: <583923.patch.1d0748aabe10@nixpkgs.nixlore.dev>
In-Reply-To: <583923@nixpkgs.nixlore.dev>
References: <583923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583923/commits/1d0748aabe10a81980ba3d55e77332f74658d098
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Samsung/CredSweeper/releases/tag/v1.19.6
---
 pkgs/development/python-modules/credsweeper/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index a1f552899cc3..f8e9957836ca 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -15,6 +15,7 @@
   humanfriendly,
   hypothesis,
   lxml,
+  lz4,
   numpy,
   odfpy,
   onnxruntime,
@@ -45,15 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.19.5";
+  version = "1.19.6";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QtParvUCqFOhEnXaWZcHZ6peF6Mrcli4epAuRZCCFZ8=";
+    hash = "sha256-ZVui8Dz9r2CAGL20UQ9XW/HmuqfsqjtNOfVSIdjrVK8=";
   };
 
   build-system = [ hatchling ];
@@ -68,6 +68,7 @@ buildPythonPackage (finalAttrs: {
     gitpython
     humanfriendly
     lxml
+    lz4
     numpy
     odfpy
     onnxruntime
