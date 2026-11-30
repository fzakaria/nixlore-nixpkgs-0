From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gocardless-pro: 3.3.0 -> 3.28.0
Date: Mon, 30 Nov 2026 14:40:04 +0000
Message-ID: <595591.patch.1ee0d122a242@nixpkgs.nixlore.dev>
In-Reply-To: <595591@nixpkgs.nixlore.dev>
References: <595591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595591/commits/1ee0d122a24246acd3cb305c47bcb8de524d27b5
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gocardless-pro/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/gocardless-pro/default.nix b/pkgs/development/python-modules/gocardless-pro/default.nix
index a04c898a727b..55095a7767a5 100644
--- a/pkgs/development/python-modules/gocardless-pro/default.nix
+++ b/pkgs/development/python-modules/gocardless-pro/default.nix
@@ -3,29 +3,26 @@
   buildPythonPackage,
   fetchFromGitHub,
   requests,
-  six,
   setuptools,
   pytestCheckHook,
   responses,
 }:
-
 buildPythonPackage rec {
   pname = "gocardless-pro";
-  version = "3.3.0";
+  version = "3.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gocardless";
     repo = "gocardless-pro-python";
     tag = "v${version}";
-    hash = "sha256-XD5GUiSHTq/DLrKo6FY4moNnbFpXkVJWM13Yu6c+tZw=";
+    hash = "sha256-bFOX1mVgxCoJytp+7RnBAmaCnI71uCEOQZZ4M1ihp84=";
   };
 
   build-system = [ setuptools ];
 
   propagatedBuildInputs = [
     requests
-    six
   ];
 
   pythonImportsCheck = [ "gocardless_pro" ];
