From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.click-option-group: 0.5.8 -> 0.5.9
Date: Fri, 10 Oct 2025 21:42:34 +0000
Message-ID: <450810.patch.9286688f2362@nixpkgs.nixlore.dev>
In-Reply-To: <450810@nixpkgs.nixlore.dev>
References: <450810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450810/commits/9286688f2362bcf3d84a61d264b05c7e626d7436
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/click-contrib/click-option-group/compare/v0.5.8...v0.5.9
---
 .../development/python-modules/click-option-group/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/click-option-group/default.nix b/pkgs/development/python-modules/click-option-group/default.nix
index 1c5c388d8df1..752959fe8a19 100644
--- a/pkgs/development/python-modules/click-option-group/default.nix
+++ b/pkgs/development/python-modules/click-option-group/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "click-option-group";
-  version = "0.5.8";
+  version = "0.5.9";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "click-contrib";
     repo = "click-option-group";
     tag = "v${version}";
-    hash = "sha256-VTJsyaJBKU+BqjQWisQOTZikGGkPaafmJ778UUOeyPs=";
+    hash = "sha256-ASzX80aZB3SQqz8AgDTJTE1jgY+MgA0P5yTW9m6+Ovk=";
   };
 
   build-system = [
