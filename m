From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scverse-misc: 0.1.3 -> 0.1.4
Date: Tue, 01 Sep 2026 20:03:16 +0000
Message-ID: <558903.patch.0ee54d21ecc6@nixpkgs.nixlore.dev>
In-Reply-To: <558903@nixpkgs.nixlore.dev>
References: <558903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558903/commits/0ee54d21ecc638f706acae71a3812366757d29bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scverse-misc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scverse-misc/default.nix b/pkgs/development/python-modules/scverse-misc/default.nix
index b5f827fa96cd..0a4357acc177 100644
--- a/pkgs/development/python-modules/scverse-misc/default.nix
+++ b/pkgs/development/python-modules/scverse-misc/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scverse-misc";
-  version = "0.1.3";
+  version = "0.1.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scverse";
     repo = "scverse-misc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5AKqvB3MFEPXgIQN7Z0LT4pW7gmJiHg1Qy7CZVnwPO8=";
+    hash = "sha256-MEtKDWCmg5B6//uwSfRGTShShE+T/bdXWGsuN/iX9bA=";
   };
 
   build-system = [
