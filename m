From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.wfuzz: 3.1.0 -> 3.1.1
Date: Mon, 15 Sep 2025 03:51:59 +0000
Message-ID: <443053.patch.86a8976f358e@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/86a8976f358e66426a412b99e762a46c694c857b
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xmendez/wfuzz/releases/tag/v3.1.1

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/wfuzz/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
index 7c09e1aa0674..2fdce5236819 100644
--- a/pkgs/development/python-modules/wfuzz/default.nix
+++ b/pkgs/development/python-modules/wfuzz/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "wfuzz";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xmendez";
     repo = "wfuzz";
     tag = "v${version}";
-    hash = "sha256-RM6QM/iR00ymg0FBUtaWAtxPHIX4u9U/t5N/UT/T6sc=";
+    hash = "sha256-OYMZHo0ujRzwOcE+EKRNPxffxVbbiMHe+AqBz7q/u2A=";
   };
 
   patches = [
@@ -80,7 +80,7 @@ buildPythonPackage rec {
   '';
 
   meta = {
-    changelog = "https://github.com/xmendez/wfuzz/releases/tag/v${version}";
+    changelog = "https://github.com/xmendez/wfuzz/releases/tag/${src.tag}";
     description = "Web content fuzzer to facilitate web applications assessments";
     longDescription = ''
       Wfuzz provides a framework to automate web applications security assessments
