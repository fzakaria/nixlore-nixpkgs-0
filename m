From: "fsagbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pglive: relax pyqtgraph
Date: Wed, 25 Mar 2026 02:52:40 +0000
Message-ID: <503232.patch.c1ea6402290c@nixpkgs.nixlore.dev>
In-Reply-To: <503232@nixpkgs.nixlore.dev>
References: <503232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503232/commits/c1ea6402290cbccea5431b3794ee6b7867262cf4
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pglive/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pglive/default.nix b/pkgs/development/python-modules/pglive/default.nix
index 44bec1217873..73ac80cfce0a 100644
--- a/pkgs/development/python-modules/pglive/default.nix
+++ b/pkgs/development/python-modules/pglive/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "numpy"
+    "pyqtgraph"
   ];
 
   passthru.optional-dependencies = {
