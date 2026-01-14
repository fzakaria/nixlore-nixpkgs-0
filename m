From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.m2crypto: 0.45.1 -> 0.46.2
Date: Wed, 14 Jan 2026 22:53:25 +0000
Message-ID: <480191.patch.0a802737af80@nixpkgs.nixlore.dev>
In-Reply-To: <480191@nixpkgs.nixlore.dev>
References: <480191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480191/commits/0a802737af8057134ca35a4950d52a4f6f111ae2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/m2crypto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
index 6adbd2e3e048..743e2c23f98e 100644
--- a/pkgs/development/python-modules/m2crypto/default.nix
+++ b/pkgs/development/python-modules/m2crypto/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "m2crypto";
-  version = "0.45.1";
+  version = "0.46.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0PyBqIKO2/QwhDKzBAvwa7JrrZWruefUaQthGFUeduw=";
+    hash = "sha256-E8L6iVYve4r0DMdLVfSQvl4quMz7c58RwW085iIaYbo=";
   };
 
   build-system = [ setuptools ];
