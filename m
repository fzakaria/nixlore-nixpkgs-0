From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.uqbar: 0.7.4 -> 0.9.5
Date: Tue, 05 Aug 2025 02:51:59 +0000
Message-ID: <431074.patch.65d4759e81f7@nixpkgs.nixlore.dev>
In-Reply-To: <431074@nixpkgs.nixlore.dev>
References: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074/commits/65d4759e81f755762cf0065c470f1f6e7aaa0cc0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/josiah-wolf-oberholtzer/uqbar/releases/tag/v0.9.5

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/uqbar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
index 68eca27e0128..4b19a46863cc 100644
--- a/pkgs/development/python-modules/uqbar/default.nix
+++ b/pkgs/development/python-modules/uqbar/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "uqbar";
-  version = "0.7.4";
+  version = "0.9.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-q4p+ki5wA/gYGWnt2tzCiEakk4fBl9P96ONz2ZxlCCg=";
+    hash = "sha256-MHSnuPiJu2p3NiG/bV6qFUO90xQEFcyQrcxMY0hw8E8=";
   };
 
   postPatch = ''
