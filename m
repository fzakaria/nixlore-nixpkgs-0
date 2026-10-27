From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.array-api-compat: 1.15 -> 1.16
Date: Tue, 27 Oct 2026 13:54:35 +0000
Message-ID: <579660.patch.941a964d78af@nixpkgs.nixlore.dev>
In-Reply-To: <579660@nixpkgs.nixlore.dev>
References: <579660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579660/commits/941a964d78aff69146d5b7acdc3d232d4bb2a75f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/array-api-compat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/array-api-compat/default.nix b/pkgs/development/python-modules/array-api-compat/default.nix
index 383dd9cc332b..d10d770e50d5 100644
--- a/pkgs/development/python-modules/array-api-compat/default.nix
+++ b/pkgs/development/python-modules/array-api-compat/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "array-api-compat";
-  version = "1.15";
+  version = "1.16";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "data-apis";
     repo = "array-api-compat";
     tag = finalAttrs.version;
-    hash = "sha256-z6B+lOYciT71Uz3Py9M/8x7R+8IZ46nd8i8AYot5Rlo=";
+    hash = "sha256-NV67lojrDtI0KWGyUCFnH//kEtf7pUMWTxcOT9op8qg=";
   };
 
   build-system = [
