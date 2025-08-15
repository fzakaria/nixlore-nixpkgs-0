From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.xmlsec: 1.3.15 -> 1.3.16
Date: Fri, 15 Aug 2025 07:51:25 +0000
Message-ID: <433925.patch.71bde0dfb1b3@nixpkgs.nixlore.dev>
In-Reply-To: <433925@nixpkgs.nixlore.dev>
References: <433925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433925/commits/71bde0dfb1b3089a23472e40a44f08a46e3820a0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/xmlsec/python-xmlsec/releases/tag/1.3.16
---
 pkgs/development/python-modules/xmlsec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xmlsec/default.nix b/pkgs/development/python-modules/xmlsec/default.nix
index 7df8431b77ce..159500e51baf 100644
--- a/pkgs/development/python-modules/xmlsec/default.nix
+++ b/pkgs/development/python-modules/xmlsec/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage rec {
   pname = "xmlsec";
-  version = "1.3.15";
+  version = "1.3.16";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-uqhWuD0AEuJ45vbL7JasgSjeZnyp+pou6wLHUugW9tg=";
+    hash = "sha256-K2xwVExtHUygBqqjFJWODvNRTcgf/94bI/LsQaV5H50=";
   };
 
   build-system = [ setuptools-scm ];
