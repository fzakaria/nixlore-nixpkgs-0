From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oelint-data: 1.5.25 -> 1.5.27
Date: Wed, 04 Nov 2026 18:36:32 +0000
Message-ID: <583281.patch.858d207abbdd@nixpkgs.nixlore.dev>
In-Reply-To: <583281@nixpkgs.nixlore.dev>
References: <583281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583281/commits/858d207abbddd96e850b2737130872a35af54c53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oelint-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oelint-data/default.nix b/pkgs/development/python-modules/oelint-data/default.nix
index d9706fa5ab5f..9d4d1e9e3703 100644
--- a/pkgs/development/python-modules/oelint-data/default.nix
+++ b/pkgs/development/python-modules/oelint-data/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oelint-data";
-  version = "1.5.25";
+  version = "1.5.27";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "priv-kweihmann";
     repo = "oelint-data";
     tag = finalAttrs.version;
-    hash = "sha256-fDmC4ZHhG62hSEiLbtFmAIhfdm1GVQlfy84/rPaeOtU=";
+    hash = "sha256-oxvCXsfe3GU7uvlUSQfhIms94uLvNwSBdKPVrm85qo0=";
   };
 
   build-system = [
