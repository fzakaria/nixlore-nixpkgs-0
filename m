From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.icdiff: fix src reproducibility
Date: Tue, 20 Jan 2026 19:04:05 +0000
Message-ID: <482036.patch.75decc7157e2@nixpkgs.nixlore.dev>
In-Reply-To: <482036@nixpkgs.nixlore.dev>
References: <482036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482036/commits/75decc7157e2d72d5101fcc77f246c403bf8cfc3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/icdiff/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/icdiff/default.nix b/pkgs/development/python-modules/icdiff/default.nix
index 89587e1f8749..2f66930dacd0 100644
--- a/pkgs/development/python-modules/icdiff/default.nix
+++ b/pkgs/development/python-modules/icdiff/default.nix
@@ -23,8 +23,7 @@ buildPythonPackage rec {
     owner = "jeffkaufman";
     repo = "icdiff";
     tag = "release-${version}";
-    hash = "sha256-ykQLF2b47RZSlrJXYpZ03evhpcGfVyTYwpO2UbmWqrY=";
-    deepClone = true;
+    hash = "sha256-SbgUBWaNT8akYKXYef/94vqZqJannZv+TxfbCnHKQtw=";
   };
 
   patches = [ ./0001-Don-t-test-black-or-flake8.patch ];
