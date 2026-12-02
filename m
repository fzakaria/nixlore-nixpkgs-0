From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typing-validation: 2.2.1 -> 2.3.0
Date: Wed, 02 Dec 2026 07:40:43 +0000
Message-ID: <596465.patch.3c42c70a3afb@nixpkgs.nixlore.dev>
In-Reply-To: <596465@nixpkgs.nixlore.dev>
References: <596465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596465/commits/3c42c70a3afb488d6b6b11a349cf2c2c998b9a11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typing-validation/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typing-validation/default.nix b/pkgs/development/python-modules/typing-validation/default.nix
index 4e01ff70c149..ce57f0f0e005 100644
--- a/pkgs/development/python-modules/typing-validation/default.nix
+++ b/pkgs/development/python-modules/typing-validation/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "typing-validation";
-  version = "2.2.1";
+  version = "2.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "hashberg-io";
     repo = "typing-validation";
     tag = "v${version}";
-    hash = "sha256-zOVMSutuRh3+7hNB36NGBqHToxYD3QohTAMPWQcSjD8=";
+    hash = "sha256-XtIXV56fvomUXdcKvLVIx24IQ/kTxpZccBljvjqKo6c=";
   };
 
   postPatch = ''
