From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.hepdata-validator: pytest-cov -> pytest-cov-stub
Date: Tue, 10 Nov 2026 16:19:04 +0000
Message-ID: <586222.patch.e77c5ce31e00@nixpkgs.nixlore.dev>
In-Reply-To: <586222@nixpkgs.nixlore.dev>
References: <586222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586222/commits/e77c5ce31e00f8effd6e9886818f56cc6189fddc
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hepdata-validator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hepdata-validator/default.nix b/pkgs/development/python-modules/hepdata-validator/default.nix
index c07d048d3f3c..c678f076bbc7 100644
--- a/pkgs/development/python-modules/hepdata-validator/default.nix
+++ b/pkgs/development/python-modules/hepdata-validator/default.nix
@@ -9,7 +9,7 @@
   pyyaml,
   requests,
   pytestCheckHook,
-  pytest-cov,
+  pytest-cov-stub,
   mock,
 }:
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     mock
-    pytest-cov
+    pytest-cov-stub
     pytestCheckHook
   ];
 
