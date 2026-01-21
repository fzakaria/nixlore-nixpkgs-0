From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.typecode: 30.0.2 -> 30.1.0
Date: Wed, 21 Jan 2026 17:42:55 +0000
Message-ID: <482364.patch.8ee39d9b0f62@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364/commits/8ee39d9b0f6274cdc24ada821977dcc5da7405f3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aboutcode-org/typecode/releases/tag/v30.1.0

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/typecode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typecode/default.nix b/pkgs/development/python-modules/typecode/default.nix
index 6081949be6e1..68ae5ac23069 100644
--- a/pkgs/development/python-modules/typecode/default.nix
+++ b/pkgs/development/python-modules/typecode/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage rec {
   pname = "typecode";
-  version = "30.0.2";
+  version = "30.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-F2idIK8K5hFueX7yxd5l8M6AkSjPDmhHmzS9a6S8OJg=";
+    hash = "sha256-/KNhekPDB1eGVtcGNMKHx9oyruP97of7ydzx+9P7dQ8=";
   };
 
   dontConfigure = true;
