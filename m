From: "Aaron Honeycutt" <aaronhoneycutt@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uefi-firmware-parser: add setuptools-scm and remove wheel to build dependencies
Date: Wed, 10 Jun 2026 15:43:26 +0000
Message-ID: <530407.patch.b6415185d25b@nixpkgs.nixlore.dev>
In-Reply-To: <530407@nixpkgs.nixlore.dev>
References: <530407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530407/commits/b6415185d25b5b88f0851714e6331825ac4d8c1b
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
