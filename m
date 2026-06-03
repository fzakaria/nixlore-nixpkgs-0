From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lxst: 0.4.4 -> libs-6
Date: Wed, 03 Jun 2026 12:41:03 +0000
Message-ID: <527538.patch.32b37bbe2df4@nixpkgs.nixlore.dev>
In-Reply-To: <527538@nixpkgs.nixlore.dev>
References: <527538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527538/commits/32b37bbe2df4aa5982f5b8ce713025176aac4670
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxst/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxst/default.nix b/pkgs/development/python-modules/lxst/default.nix
index d50f6127098e..71efcb41f1e6 100644
--- a/pkgs/development/python-modules/lxst/default.nix
+++ b/pkgs/development/python-modules/lxst/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lxst";
-  version = "0.4.4";
+  version = "libs-6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "markqvist";
     repo = "lxst";
     tag = finalAttrs.version;
-    hash = "sha256-MAJ1n6EUZ6FmIfKKuM2ppbTVrWkxpjC5KIICo5stc+k=";
+    hash = "sha256-6fh10TditFG7GMpOfOsgOxxgBXpVmsmwtFN65m5IrYc=";
   };
 
   build-system = [
