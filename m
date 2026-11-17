From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.responses: 0.26.2 -> 0.26.3
Date: Tue, 17 Nov 2026 09:42:27 +0000
Message-ID: <589427.patch.fa8c1b5ae107@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/fa8c1b5ae107cb5e088d013be30b710ee227be00
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/getsentry/responses/blob/0.26.3/CHANGES
---
 pkgs/development/python-modules/responses/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/responses/default.nix b/pkgs/development/python-modules/responses/default.nix
index 0d094fd47134..ad0c8579fed4 100644
--- a/pkgs/development/python-modules/responses/default.nix
+++ b/pkgs/development/python-modules/responses/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "responses";
-  version = "0.26.2";
+  version = "0.26.3";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "getsentry";
     repo = "responses";
     tag = version;
-    hash = "sha256-8+zc7UebB9pBLC5nc7QtuXQIoQ+k+NH1XvajQMGIXNg=";
+    hash = "sha256-80NVKgzRikxXsHQiDdiXoJ2QdB+668NK0L66JarCa3M=";
   };
 
   nativeBuildInputs = [ setuptools ];
