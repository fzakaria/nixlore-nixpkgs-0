From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-izone: 1.3.11 -> 1.3.12
Date: Wed, 28 Oct 2026 05:04:50 +0000
Message-ID: <579929.patch.c39efd4d6fd0@nixpkgs.nixlore.dev>
In-Reply-To: <579929@nixpkgs.nixlore.dev>
References: <579929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579929/commits/c39efd4d6fd05b39b4cc3813b1c6e528d788a82e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Swamp-Ig/pizone/compare/v1.3.11...v1.3.12
---
 pkgs/development/python-modules/python-izone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-izone/default.nix b/pkgs/development/python-modules/python-izone/default.nix
index 61e364d95f08..4b72fc0d2fb8 100644
--- a/pkgs/development/python-modules/python-izone/default.nix
+++ b/pkgs/development/python-modules/python-izone/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "python-izone";
-  version = "1.3.11";
+  version = "1.3.12";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "Swamp-Ig";
     repo = "pizone";
     tag = "v${version}";
-    hash = "sha256-I6lenTAcGWwE6CJ7vCfEL5VdIa1VMwIYOSoe5K9vtAg=";
+    hash = "sha256-G4Hx3gXIaASZ6SKC+q3Gowc/JKOmTVC0ACUy+DrZegg=";
   };
 
   build-system = [
