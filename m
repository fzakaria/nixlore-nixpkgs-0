From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.m2crypto: 0.45.1 -> 0.46.2
Date: Tue, 07 Oct 2025 05:49:33 +0000
Message-ID: <449367.patch.edbb9321f9bf@nixpkgs.nixlore.dev>
In-Reply-To: <449367@nixpkgs.nixlore.dev>
References: <449367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449367/commits/edbb9321f9bf7ea38a89ab4708baf64d115e86b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/m2crypto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
index da94945fa869..d150fd8fd7be 100644
--- a/pkgs/development/python-modules/m2crypto/default.nix
+++ b/pkgs/development/python-modules/m2crypto/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "m2crypto";
-  version = "0.45.1";
+  version = "0.46.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0PyBqIKO2/QwhDKzBAvwa7JrrZWruefUaQthGFUeduw=";
+    hash = "sha256-E8L6iVYve4r0DMdLVfSQvl4quMz7c58RwW085iIaYbo=";
   };
 
   build-system = [ setuptools ];
