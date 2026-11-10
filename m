From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.hepdata-lib: pytest-cov -> pytest-cov-stub
Date: Tue, 10 Nov 2026 16:19:03 +0000
Message-ID: <586222.patch.5f744f63a6df@nixpkgs.nixlore.dev>
In-Reply-To: <586222@nixpkgs.nixlore.dev>
References: <586222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586222/commits/5f744f63a6df3f391b92a42367b2243b7e034cc6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hepdata-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hepdata-lib/default.nix b/pkgs/development/python-modules/hepdata-lib/default.nix
index deb4b02a6b58..a0edc79f27ae 100644
--- a/pkgs/development/python-modules/hepdata-lib/default.nix
+++ b/pkgs/development/python-modules/hepdata-lib/default.nix
@@ -11,7 +11,7 @@
   root,
   imagemagick,
   pytestCheckHook,
-  pytest-cov,
+  pytest-cov-stub,
   withRootSupport ? false,
 }:
 
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     (imagemagick.override { ghostscriptSupport = true; })
-    pytest-cov
+    pytest-cov-stub
     pytestCheckHook
   ];
 
