From: "Aaron Honeycutt" <aaronhoneycutt@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uefi-firmware-parser: add setuptools-scm and remove wheel to build dependencies
Date: Thu, 11 Jun 2026 00:58:54 +0000
Message-ID: <530558.patch.2838c6f7c474@nixpkgs.nixlore.dev>
In-Reply-To: <530558@nixpkgs.nixlore.dev>
References: <530558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530558/commits/2838c6f7c474191604cae6be7e80f1291b064c5e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6415185d25b5b88f0851714e6331825ac4d8c1b)
---
 .../python-modules/uefi-firmware-parser/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uefi-firmware-parser/default.nix b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
index 031880430d35..de95d2f5a495 100644
--- a/pkgs/development/python-modules/uefi-firmware-parser/default.nix
+++ b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   nix-update-script,
   setuptools,
-  wheel,
+  setuptools-scm,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [
     setuptools
-    wheel
+    setuptools-scm
   ];
 
   pythonRemoveDeps = [ "future" ];
