From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scverse-misc: 0.1.4 -> 0.1.6
Date: Sat, 12 Sep 2026 20:51:19 +0000
Message-ID: <562690.patch.aad5ce606d15@nixpkgs.nixlore.dev>
In-Reply-To: <562690@nixpkgs.nixlore.dev>
References: <562690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562690/commits/aad5ce606d15af4d85c3537ff64f19a14f852e77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scverse-misc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scverse-misc/default.nix b/pkgs/development/python-modules/scverse-misc/default.nix
index 0a4357acc177..c4d7d979221d 100644
--- a/pkgs/development/python-modules/scverse-misc/default.nix
+++ b/pkgs/development/python-modules/scverse-misc/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scverse-misc";
-  version = "0.1.4";
+  version = "0.1.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scverse";
     repo = "scverse-misc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MEtKDWCmg5B6//uwSfRGTShShE+T/bdXWGsuN/iX9bA=";
+    hash = "sha256-URoqbX2wONWz0WnRxawW3fLH8iiaIBPK1poEtzW5Go0=";
   };
 
   build-system = [
