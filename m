From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pwlf: 2.5.1 -> 2.5.2
Date: Sat, 26 Jul 2025 19:30:02 +0000
Message-ID: <428671.patch.9d4ef12a2073@nixpkgs.nixlore.dev>
In-Reply-To: <428671@nixpkgs.nixlore.dev>
References: <428671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428671/commits/9d4ef12a2073e772350c70add9e3b17675d973f8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cjekel/piecewise_linear_fit_py/compare/refs/tags/v2.5.1...refs/tags/v2.5.2

Changelog: https://github.com/cjekel/piecewise_linear_fit_py/blob/refs/tags/v2.5.2/CHANGELOG.md
---
 pkgs/development/python-modules/pwlf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwlf/default.nix b/pkgs/development/python-modules/pwlf/default.nix
index 29bb30cda5db..43d1c65594b4 100644
--- a/pkgs/development/python-modules/pwlf/default.nix
+++ b/pkgs/development/python-modules/pwlf/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pwlf";
-  version = "2.5.1";
+  version = "2.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cjekel";
     repo = "piecewise_linear_fit_py";
     tag = "v${version}";
-    hash = "sha256-tUJSVMhnUdqpbiKzrpznCEgaGHGOLylFm6DzNTnvnQQ=";
+    hash = "sha256-gN4AOmtezJ1310TVcKLsJ6rOtv0rGkQ6LjVluIeYEGQ=";
   };
 
   nativeBuildInputs = [
