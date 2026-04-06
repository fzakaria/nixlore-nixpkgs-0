From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.docx2python: 4.0.0 -> 3.6.2
Date: Mon, 06 Apr 2026 16:00:13 +0000
Message-ID: <507305.patch.fa7e1d522f33@nixpkgs.nixlore.dev>
In-Reply-To: <507305@nixpkgs.nixlore.dev>
References: <507305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507305/commits/fa7e1d522f33d0afe956fdb1b83ef0c6b9407341
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.0.0 was removed by upstream
---
 pkgs/development/python-modules/docx2python/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docx2python/default.nix b/pkgs/development/python-modules/docx2python/default.nix
index 08dbbdc24756..ab96eb07d971 100644
--- a/pkgs/development/python-modules/docx2python/default.nix
+++ b/pkgs/development/python-modules/docx2python/default.nix
@@ -7,19 +7,20 @@
   setuptools,
   setuptools-scm,
   pytestCheckHook,
+  types-lxml,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "docx2python";
-  version = "4.0.0";
+  version = "3.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ShayHill";
     repo = "docx2python";
     tag = version;
-    hash = "sha256-seOm5u5PDqDaPytQ8kfVr0CJV/Uv4NtWhmANWcSLp/M=";
+    hash = "sha256-1/v8slL7EYwXM8ybcJKIdjLBKNBxHgdF4gQHDYyJg6w=";
   };
 
   build-system = [
@@ -30,6 +31,7 @@ buildPythonPackage rec {
   dependencies = [
     lxml
     paragraphs
+    types-lxml
     typing-extensions
   ];
 
