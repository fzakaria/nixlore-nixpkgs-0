From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.click-option-group: 0.5.9 -> 0.5.10
Date: Sat, 21 Nov 2026 22:08:54 +0000
Message-ID: <591501.patch.a2ea7f45cf8d@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/a2ea7f45cf8daeb64e26e3ba6f1e4fc9084de44c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/click-contrib/click-option-group/compare/v0.5.9...v0.5.10
---
 .../development/python-modules/click-option-group/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/click-option-group/default.nix b/pkgs/development/python-modules/click-option-group/default.nix
index 6e6945989486..23a03255f6d1 100644
--- a/pkgs/development/python-modules/click-option-group/default.nix
+++ b/pkgs/development/python-modules/click-option-group/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "click-option-group";
-  version = "0.5.9";
+  version = "0.5.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "click-contrib";
     repo = "click-option-group";
     tag = "v${version}";
-    hash = "sha256-ASzX80aZB3SQqz8AgDTJTE1jgY+MgA0P5yTW9m6+Ovk=";
+    hash = "sha256-NfKQNF1YMz5YeEB8ypgscq7LLAc6LgCZ4PLe8EGOfZI=";
   };
 
   build-system = [
