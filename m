From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3.pkgs.confuse: 2.1.0 -> 2.2.0
Date: Sun, 08 Feb 2026 08:56:26 +0000
Message-ID: <488255.patch.5da6b667b8d4@nixpkgs.nixlore.dev>
In-Reply-To: <488255@nixpkgs.nixlore.dev>
References: <488255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488255/commits/5da6b667b8d40545e96ffb5ce09f1e8724b9d85c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/beetbox/confuse/compare/v2.1.0...v2.2.0
---
 pkgs/development/python-modules/confuse/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/confuse/default.nix b/pkgs/development/python-modules/confuse/default.nix
index 318ae5401525..50a529c93f1a 100644
--- a/pkgs/development/python-modules/confuse/default.nix
+++ b/pkgs/development/python-modules/confuse/default.nix
@@ -8,6 +8,7 @@
 
   # dependencies
   pyyaml,
+  typing-extensions,
 
   # tests
   pytestCheckHook,
@@ -15,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "confuse";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beetbox";
     repo = "confuse";
     rev = "v${version}";
-    hash = "sha256-RKiHYAFEvksRLsXC1VrlrKzkPl72dDI4O0Y+X3MrpSs=";
+    hash = "sha256-b3wwDa33fX0hkyact4v/ET0UN0PoOJ/PFaqyMRC7Q1Q=";
   };
 
   build-system = [
@@ -31,6 +32,7 @@ buildPythonPackage rec {
 
   dependencies = [
     pyyaml
+    typing-extensions
   ];
 
   nativeCheckInputs = [
