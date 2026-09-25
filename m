From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anndata: 0.13.3.post0 -> 0.13.4
Date: Fri, 25 Sep 2026 08:20:45 +0000
Message-ID: <566759.patch.13fa113cbe6d@nixpkgs.nixlore.dev>
In-Reply-To: <566759@nixpkgs.nixlore.dev>
References: <566759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566759/commits/13fa113cbe6db0d963b90644b263861014c7ce2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anndata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
index 4117ac0ec2c7..604f03d88616 100644
--- a/pkgs/development/python-modules/anndata/default.nix
+++ b/pkgs/development/python-modules/anndata/default.nix
@@ -40,7 +40,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "anndata";
-  version = "0.13.3.post0";
+  version = "0.13.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scverse";
     repo = "anndata";
     tag = finalAttrs.version;
-    hash = "sha256-ApwWoSVfeYqIP10HbIBl/3WJTcQjiZEVKgPSiEVOiv4=";
+    hash = "sha256-jGC6W2BtMC20Egpd3lM4iAv+MT4xovNfel5BHAvadFk=";
   };
 
   build-system = [
