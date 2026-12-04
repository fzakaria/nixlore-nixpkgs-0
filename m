From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cpyparsing: 2.4.7.2.4.3 -> 2.4.7.2.4.4
Date: Fri, 04 Dec 2026 05:03:27 +0000
Message-ID: <597339.patch.43a052c4b598@nixpkgs.nixlore.dev>
In-Reply-To: <597339@nixpkgs.nixlore.dev>
References: <597339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597339/commits/43a052c4b598fc71d626fb6057843b1c3f79e3b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/evhub/cpyparsing/releases/tag/v2.4.7.2.4.4
(cherry picked from commit 29f30e16e66e5525ec9840288efeea87b9142f81)
---
 pkgs/development/python-modules/cpyparsing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cpyparsing/default.nix b/pkgs/development/python-modules/cpyparsing/default.nix
index 270a1e765961..c02c51f1f3e7 100644
--- a/pkgs/development/python-modules/cpyparsing/default.nix
+++ b/pkgs/development/python-modules/cpyparsing/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "cpyparsing";
-  version = "2.4.7.2.4.3";
+  version = "2.4.7.2.4.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-5pSZ+fhMiUIe1kLAvlyyfmcKWxtO2m0h9kQY2LrxOjg=";
+    hash = "sha256-NymuetfjYzg1NjjNlHWAslAQ92RsqLjo1fXFZXceSsc=";
   };
 
   nativeBuildInputs = [
