From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.wacz: pytest-cov -> pytest-cov-stub
Date: Tue, 10 Nov 2026 16:19:06 +0000
Message-ID: <586222.patch.db0bbe0154cc@nixpkgs.nixlore.dev>
In-Reply-To: <586222@nixpkgs.nixlore.dev>
References: <586222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586222/commits/db0bbe0154cc1444951c94fb46b06de19eafb2ef
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wacz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wacz/default.nix b/pkgs/development/python-modules/wacz/default.nix
index 6d4c0268a03d..c550aa927741 100644
--- a/pkgs/development/python-modules/wacz/default.nix
+++ b/pkgs/development/python-modules/wacz/default.nix
@@ -7,7 +7,7 @@
   boilerpy3,
   cdxj-indexer,
   frictionless,
-  pytest-cov,
+  pytest-cov-stub,
   pyyaml,
   shortuuid,
   pytestCheckHook,
@@ -60,7 +60,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-cov
+    pytest-cov-stub
   ];
 
   disabledTests = [
