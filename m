From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pygitguardian: 1.25.0 -> 1.26.0
Date: Mon, 10 Nov 2025 19:30:53 +0000
Message-ID: <460443.patch.c1a4f1da330d@nixpkgs.nixlore.dev>
In-Reply-To: <460443@nixpkgs.nixlore.dev>
References: <460443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460443/commits/c1a4f1da330ddccf48fed947763ddc6d6e45f8de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GitGuardian/py-gitguardian/compare/v1.25.0...v1.26.0

Changelog: https://github.com/GitGuardian/py-gitguardian/blob/v1.26.0/CHANGELOG.md
---
 pkgs/development/python-modules/pygitguardian/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygitguardian/default.nix b/pkgs/development/python-modules/pygitguardian/default.nix
index 2c5468f77363..ec4cd9420f14 100644
--- a/pkgs/development/python-modules/pygitguardian/default.nix
+++ b/pkgs/development/python-modules/pygitguardian/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "pygitguardian";
-  version = "1.25.0";
+  version = "1.26.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "GitGuardian";
     repo = "py-gitguardian";
     tag = "v${version}";
-    hash = "sha256-XcmLaEnQ5cUTd71xvgvdS418RGOzpKydUDoSdVC/mgo=";
+    hash = "sha256-CwGmNyY4U1vt7CHuO4nS1TuUJWm6Ok8vIE3kRG/qles=";
   };
 
   pythonRelaxDeps = [
