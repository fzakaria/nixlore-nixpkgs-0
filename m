From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sunpy: 8.0.0 -> 8.1dev
Date: Fri, 27 Mar 2026 17:33:39 +0000
Message-ID: <504167.patch.7245f9b13a91@nixpkgs.nixlore.dev>
In-Reply-To: <504167@nixpkgs.nixlore.dev>
References: <504167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504167/commits/7245f9b13a91ffbc0c4cb8904e0f1f9bfe8d5e67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sunpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
index 23c9cddd7a95..64e75f3abf00 100644
--- a/pkgs/development/python-modules/sunpy/default.nix
+++ b/pkgs/development/python-modules/sunpy/default.nix
@@ -61,7 +61,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sunpy";
-  version = "8.0.0";
+  version = "8.1dev";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -69,7 +69,7 @@ buildPythonPackage (finalAttrs: {
     owner = "sunpy";
     repo = "sunpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VR0FvIkskjL1rvc0xOp+DSS+ocTJAAk4NYkO8+kpqmA=";
+    hash = "sha256-L1pQoGw9uIce4wZMeh8eItbMDjiMqlnEtLbyweJUKmM=";
   };
 
   build-system = [
