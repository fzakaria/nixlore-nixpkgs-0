From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.jedi: add cacert to nativeCheckInputs
Date: Thu, 29 Oct 2026 23:24:49 +0000
Message-ID: <580722.patch.2371432505b3@nixpkgs.nixlore.dev>
In-Reply-To: <580722@nixpkgs.nixlore.dev>
References: <580722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580722/commits/2371432505b315bfba15ab9edf6f5f195be2cea2
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jedi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index 048f45f75c29..73a11c913251 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -12,6 +12,7 @@
 
   # tests
   attrs,
+  cacert,
   pytestCheckHook,
 }:
 
@@ -34,6 +35,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     attrs
+    cacert
     pytestCheckHook
   ];
 
