From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.logical-unification: use pytest-benchmark-stub
Date: Sat, 07 Nov 2026 03:07:25 +0000
Message-ID: <584255.patch.baf663775424@nixpkgs.nixlore.dev>
In-Reply-To: <584255@nixpkgs.nixlore.dev>
References: <584255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584255/commits/baf6637754246f8753e26e215593b569cb4e3d4e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/logical-unification/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/logical-unification/default.nix b/pkgs/development/python-modules/logical-unification/default.nix
index 55801dc2819f..5307e47893d2 100644
--- a/pkgs/development/python-modules/logical-unification/default.nix
+++ b/pkgs/development/python-modules/logical-unification/default.nix
@@ -8,7 +8,7 @@
   py,
   pytestCheckHook,
   pytest-html,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   setuptools,
   setuptools-scm,
 }:
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
     py
     pytestCheckHook
     pytest-html
-    pytest-benchmark # Needed for the `--benchmark-skip` flag
+    pytest-benchmark-stub
   ];
 
   pytestFlags = [
