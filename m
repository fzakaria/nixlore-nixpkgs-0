From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.heatshrink2: 0.14.0 -> 0.15.0
Date: Mon, 16 Nov 2026 12:18:59 +0000
Message-ID: <588986.patch.efd9eb7ed739@nixpkgs.nixlore.dev>
In-Reply-To: <588986@nixpkgs.nixlore.dev>
References: <588986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588986/commits/efd9eb7ed739e2fc5109006ad0704c1644b72d47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/heatshrink2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/heatshrink2/default.nix b/pkgs/development/python-modules/heatshrink2/default.nix
index 5784d56c221f..6c5f52cca6d0 100644
--- a/pkgs/development/python-modules/heatshrink2/default.nix
+++ b/pkgs/development/python-modules/heatshrink2/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage rec {
   pname = "heatshrink2";
-  version = "0.14.0";
+  version = "0.15.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     repo = "pyheatshrink";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-2bCk9bS/6hjbBJ30fpTt750A3vAvq4HOXmbpxOLRuj4=";
+    hash = "sha256-gP2DqFzGdlhQeG4QYHR+2ofVKlYISjLS9dnzg+u77tc=";
   };
 
   pythonImportsCheck = [ "heatshrink2" ];
