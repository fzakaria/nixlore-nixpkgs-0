From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.google-cloud-firestore: pin to pytest 9.1
Date: Sat, 21 Nov 2026 22:07:59 +0000
Message-ID: <591501.patch.04b731d01811@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/04b731d01811c298606857ae45dc1366fadb8cd6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pytest.PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.
---
 .../python-modules/google-cloud-firestore/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-firestore/default.nix b/pkgs/development/python-modules/google-cloud-firestore/default.nix
index 77967e52b7c6..3869f9c43bb9 100644
--- a/pkgs/development/python-modules/google-cloud-firestore/default.nix
+++ b/pkgs/development/python-modules/google-cloud-firestore/default.nix
@@ -13,7 +13,7 @@
   proto-plus,
   protobuf,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pythonAtLeast,
   pythonOlder,
   pyyaml,
@@ -54,7 +54,7 @@ buildPythonPackage (finalAttrs: {
     google-cloud-testutils
     mock
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
     pyyaml
   ]
   ++ lib.optionals (pythonOlder "3.14") [ aiounittest ];
