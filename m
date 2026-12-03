From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.python-izone: 1.3.12 -> 2.1.2
Date: Thu, 03 Dec 2026 01:25:45 +0000
Message-ID: <596878.patch.c22d32227330@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/c22d32227330e43cc795a5849cb69335ba0b2b3c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Swamp-Ig/pizone/compare/v1.3.12...v2.1.2
---
 pkgs/development/python-modules/python-izone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-izone/default.nix b/pkgs/development/python-modules/python-izone/default.nix
index 5b7dca352287..b2a45783d9e3 100644
--- a/pkgs/development/python-modules/python-izone/default.nix
+++ b/pkgs/development/python-modules/python-izone/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-izone";
-  version = "1.3.12";
+  version = "2.1.2";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Swamp-Ig";
     repo = "pizone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G4Hx3gXIaASZ6SKC+q3Gowc/JKOmTVC0ACUy+DrZegg=";
+    hash = "sha256-9ZixVzeXEC6V3XrXRgvan40BWfoZGpC2X+4O98ZsD/U=";
   };
 
   build-system = [
