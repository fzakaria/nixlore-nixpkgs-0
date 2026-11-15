From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghauri: 1.3.8 -> 1.4.3
Date: Sun, 15 Nov 2026 02:37:47 +0000
Message-ID: <588447.patch.ca45fe1a8e09@nixpkgs.nixlore.dev>
In-Reply-To: <588447@nixpkgs.nixlore.dev>
References: <588447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588447/commits/ca45fe1a8e098e52fc28c69461266fdef9be6da9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/r0oth3x49/ghauri/releases/tag/1.4.3
---
 pkgs/by-name/gh/ghauri/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gh/ghauri/package.nix b/pkgs/by-name/gh/ghauri/package.nix
index 5c13aa3efbfa..440815835b3f 100644
--- a/pkgs/by-name/gh/ghauri/package.nix
+++ b/pkgs/by-name/gh/ghauri/package.nix
@@ -6,25 +6,24 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ghauri";
-  version = "1.3.8";
+  version = "1.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "r0oth3x49";
     repo = "ghauri";
     tag = finalAttrs.version;
-    hash = "sha256-GEUuQMtp8XO32uOIILWiMfngPXx/3vCKk+YbA0E13rg=";
+    hash = "sha256-sZooW50kvgz52xAy1xCdzL+6g4Az914ZcFfdxZllTts=";
   };
 
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
     chardet
     colorama
     requests
     tldextract
+    ua-generator
   ];
 
   # Project has no tests
