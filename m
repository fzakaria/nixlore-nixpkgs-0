From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.levenshtein: 0.27.1 -> 0.27.3
Date: Sun, 30 Nov 2025 05:08:07 +0000
Message-ID: <466481.patch.b4ecb446df36@nixpkgs.nixlore.dev>
In-Reply-To: <466481@nixpkgs.nixlore.dev>
References: <466481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466481/commits/b4ecb446df366f9e7c3a5ff9777700bf3da266e8
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/levenshtein/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/levenshtein/default.nix b/pkgs/development/python-modules/levenshtein/default.nix
index 628f89cf40a4..a365bcf924a6 100644
--- a/pkgs/development/python-modules/levenshtein/default.nix
+++ b/pkgs/development/python-modules/levenshtein/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage rec {
   pname = "levenshtein";
-  version = "0.27.1";
+  version = "0.27.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "Levenshtein";
     tag = "v${version}";
-    hash = "sha256-EFEyP7eqB4sUQ2ksD67kCr0BEShTiKWbk1PxXOUOGc4=";
+    hash = "sha256-iKWS7gm0t3yPgeX5N09cTa3N1C6GXvIALueO8DlfLfE=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "Cython>=3.0.12,<3.1.0" Cython
+      --replace-fail "Cython>=3.1.6,<3.2.0" Cython
   '';
 
   build-system = [
