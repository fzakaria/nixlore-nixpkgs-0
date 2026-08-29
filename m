From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pykcs11: 1.5.18 -> 1.5.21
Date: Sat, 29 Aug 2026 09:53:34 +0000
Message-ID: <557650.patch.c59a5e4cc71b@nixpkgs.nixlore.dev>
In-Reply-To: <557650@nixpkgs.nixlore.dev>
References: <557650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557650/commits/c59a5e4cc71bc37c632486dc010a9991cf717733
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykcs11/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykcs11/default.nix b/pkgs/development/python-modules/pykcs11/default.nix
index 51a54bdee1d4..dcee581be833 100644
--- a/pkgs/development/python-modules/pykcs11/default.nix
+++ b/pkgs/development/python-modules/pykcs11/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "pykcs11";
-  version = "1.5.18";
+  version = "1.5.21";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Ev2HizaYIdgMG+ihQMheig+xNY/Kq6ZspmhpITaS8ic=";
+    hash = "sha256-WBpS7dKdMzpCC1tCLdoLiKFMXsf6iYtY62lpRFo+RVQ=";
   };
 
   build-system = [ setuptools ];
