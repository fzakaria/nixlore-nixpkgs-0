From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.herepy: 3.6.5 -> 3.6.6
Date: Tue, 27 Oct 2026 00:23:44 +0000
Message-ID: <579457.patch.670afb887944@nixpkgs.nixlore.dev>
In-Reply-To: <579457@nixpkgs.nixlore.dev>
References: <579457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579457/commits/670afb887944bfd7e040365ac1c3687b07614932
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/abdullahselek/HerePy/compare/3.6.5...3.6.6

Changelog: https://github.com/abdullahselek/HerePy/releases/tag/3.6.6
---
 pkgs/development/python-modules/herepy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/herepy/default.nix b/pkgs/development/python-modules/herepy/default.nix
index 19278241c99b..0d5c3812c8f1 100644
--- a/pkgs/development/python-modules/herepy/default.nix
+++ b/pkgs/development/python-modules/herepy/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  hatchling,
   requests,
   pytestCheckHook,
   responses,
@@ -10,17 +10,17 @@
 
 buildPythonPackage rec {
   pname = "herepy";
-  version = "3.6.5";
+  version = "3.6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "abdullahselek";
     repo = "HerePy";
     tag = version;
-    hash = "sha256-8DwzzC0sTrGnMpuADc55HCIeH/KyWacv8X+Ubh+n7ZM=";
+    hash = "sha256-JJUfQClB4gExxqNfL8u//HCvnO049hm8n3zuRnB0sBE=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [ requests ];
 
