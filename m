From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atopile: 0.12.4 -> 0.12.5
Date: Thu, 22 Jan 2026 01:52:36 +0000
Message-ID: <482508.patch.d4b8c860f314@nixpkgs.nixlore.dev>
In-Reply-To: <482508@nixpkgs.nixlore.dev>
References: <482508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482508/commits/d4b8c860f31425510c08c70461e60d19a6da70dd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atopile/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index 29efa818ec59..50bdeb18a84a 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -64,7 +64,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "atopile";
-  version = "0.12.4";
+  version = "0.12.5";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -73,17 +73,9 @@ buildPythonPackage (finalAttrs: {
     owner = "atopile";
     repo = "atopile";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SB6D1738t3kQJI+V9ClVsByHm6BsLl078N/wDAHJE6E=";
+    hash = "sha256-/1vkYGG3OHyeFpzbvRoAxUtLQLePKE2jwQx8o/CTErQ=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "migrate-to-pygls-v2.patch";
-      url = "https://github.com/atopile/atopile/pull/1533.patch";
-      hash = "sha256-yyRtYFwwcwliz38l7WkzT+zvi+uxWzHdZ06cl8q09Ec=";
-    })
-  ];
-
   build-system = [
     hatchling
     scikit-build-core
@@ -140,7 +132,6 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     "posthog"
     "prompt-toolkit"
-    "zstd"
   ];
 
   pythonImportsCheck = [ "atopile" ];
