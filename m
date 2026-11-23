From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.pytest-mh: 1.0.29 -> 1.0.30
Date: Mon, 23 Nov 2026 02:56:50 +0000
Message-ID: <591949.patch.1aba32d4fb1d@nixpkgs.nixlore.dev>
In-Reply-To: <591949@nixpkgs.nixlore.dev>
References: <591949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591949/commits/1aba32d4fb1d5ca526b19df996791724362af5a0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/next-actions/pytest-mh/releases/tag/1.0.30
(cherry picked from commit eedadbd4814beba8226884514d703cf6c2fe50d0)
---
 pkgs/development/python-modules/pytest-mh/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-mh/default.nix b/pkgs/development/python-modules/pytest-mh/default.nix
index 74104e307408..2d2432a1d720 100644
--- a/pkgs/development/python-modules/pytest-mh/default.nix
+++ b/pkgs/development/python-modules/pytest-mh/default.nix
@@ -7,6 +7,7 @@
   hatch-requirements-txt,
   ansible-pylibssh,
   colorama,
+  jc,
   pytest,
   pyyaml,
   gitUpdater,
@@ -14,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-mh";
-  version = "1.0.29";
+  version = "1.0.30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "next-actions";
     repo = "pytest-mh";
     tag = finalAttrs.version;
-    hash = "sha256-1QaqHDS+eU1O2aLWtdd6XWxErwqONAPngKe8FqYAmJY=";
+    hash = "sha256-nmRM0LEA93LaCTexOCC5NjrldlriJALSWwTuYerxngc=";
   };
 
   build-system = [
@@ -33,6 +34,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     ansible-pylibssh
     colorama
+    jc
     pytest
     pyyaml
   ];
