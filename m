From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pox: 0.3.6 -> 0.3.7
Date: Thu, 22 Jan 2026 10:01:50 +0000
Message-ID: <482636.patch.fe352d3acc65@nixpkgs.nixlore.dev>
In-Reply-To: <482636@nixpkgs.nixlore.dev>
References: <482636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482636/commits/fe352d3acc655368e902b5a20a025166d534d53b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pox/default.nix b/pkgs/development/python-modules/pox/default.nix
index 88d26a073b3c..bc117dd5e3c2 100644
--- a/pkgs/development/python-modules/pox/default.nix
+++ b/pkgs/development/python-modules/pox/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "pox";
-  version = "0.3.6";
+  version = "0.3.7";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-hO7tOWABWaYoBKrPwA41Pt6q5n2MZHzKqrc6bv7T9gU=";
+    hash = "sha256-BlL28hA/5tS6Y4vrb6jT6KaP1EvLYzFcYUEYUVvMOvs=";
   };
 
   # Test sare failing the sandbox
