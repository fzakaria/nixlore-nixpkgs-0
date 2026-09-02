From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/93] python3Packages.pytrafikverket: 1.1.1 -> 2.0.0
Date: Wed, 02 Sep 2026 20:40:07 +0000
Message-ID: <559280.patch.355c14ee1f67@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/355c14ee1f678c623e841962ecdd9ca4070e6766
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gjohansson-ST/pytrafikverket/releases/tag/v2.0.0
---
 pkgs/development/python-modules/pytrafikverket/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytrafikverket/default.nix b/pkgs/development/python-modules/pytrafikverket/default.nix
index 2f9001ce03f6..462b3c67e017 100644
--- a/pkgs/development/python-modules/pytrafikverket/default.nix
+++ b/pkgs/development/python-modules/pytrafikverket/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "pytrafikverket";
-  version = "1.1.1";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-yfo36fAVC2LaresQ1QcXq2EGhGtkVzNbWvD6lynhusQ=";
+    hash = "sha256-iSHRqQ4spfyXHepYVJ6dcC5fH7Aw2YlKFAnip3V8gNQ=";
   };
 
   build-system = [ poetry-core ];
