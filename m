From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.sigima: remove unneeded test deps
Date: Wed, 11 Nov 2026 17:48:54 +0000
Message-ID: <586824.patch.858e0f361cb1@nixpkgs.nixlore.dev>
In-Reply-To: <586824@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824/commits/858e0f361cb160911f37e378f168e63fd9bceddb
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/sigima/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/sigima/default.nix b/pkgs/development/python-modules/sigima/default.nix
index ea8d97373642..fe4ba9d15b9a 100644
--- a/pkgs/development/python-modules/sigima/default.nix
+++ b/pkgs/development/python-modules/sigima/default.nix
@@ -38,8 +38,6 @@
   sphinx-design,
   sphinx-gallery,
   sphinx-intl,
-  pytest,
-  pytest-xvfb,
 
   # tests
   pytestCheckHook,
@@ -108,10 +106,6 @@ buildPythonPackage (finalAttrs: {
       pyqt5
       qtpy
     ];
-    test = [
-      pytest
-      pytest-xvfb
-    ];
   };
 
   nativeCheckInputs = [
