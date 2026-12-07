From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymiele: 0.6.3 -> 0.6.4
Date: Mon, 07 Dec 2026 13:13:10 +0000
Message-ID: <598762.patch.0c5417c10a03@nixpkgs.nixlore.dev>
In-Reply-To: <598762@nixpkgs.nixlore.dev>
References: <598762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598762/commits/0c5417c10a0352f9fe96f3549c8586f3944faee2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymiele/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymiele/default.nix b/pkgs/development/python-modules/pymiele/default.nix
index 2796bf234b77..d5c35775b4d0 100644
--- a/pkgs/development/python-modules/pymiele/default.nix
+++ b/pkgs/development/python-modules/pymiele/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pymiele";
-  version = "0.6.3";
+  version = "0.6.4";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-3GNjfRenX3fNGk1GVv9wMzZr7z+OhEGYmvJebQ0WsJ4=";
+    hash = "sha256-G16GIj87AIgtsBRGOFvWJGChtnahsytKtGTk34uvoxg=";
   };
 
   build-system = [ setuptools ];
