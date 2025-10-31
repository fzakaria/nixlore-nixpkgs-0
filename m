From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.super-collections: 0.5.4 -> 0.6.2
Date: Fri, 31 Oct 2025 13:29:40 +0000
Message-ID: <457242.patch.a0ac0db99956@nixpkgs.nixlore.dev>
In-Reply-To: <457242@nixpkgs.nixlore.dev>
References: <457242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457242/commits/a0ac0db99956d5be100e57682154a1bed1cfe6cb
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/super-collections/default.nix            | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/super-collections/default.nix b/pkgs/development/python-modules/super-collections/default.nix
index edd693d512ad..b33a228292f3 100644
--- a/pkgs/development/python-modules/super-collections/default.nix
+++ b/pkgs/development/python-modules/super-collections/default.nix
@@ -6,18 +6,19 @@
   hjson,
   pytestCheckHook,
   rich,
+  pyyaml,
 }:
 
 buildPythonPackage rec {
   pname = "super-collections";
-  version = "0.5.4";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fralau";
     repo = "super-collections";
     tag = "v${version}";
-    hash = "sha256-gp5BREoa1oHGm1ymDlIdlLTqyIvB0RmkNLYDJssI3VE=";
+    hash = "sha256-7QW5cL+TZlPX8ZMNNH+xZSGNIGr8Cy2jP1oSWy5tKaY=";
   };
 
   build-system = [
@@ -31,6 +32,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     rich
+    pyyaml
   ];
 
   pythonImportsCheck = [
