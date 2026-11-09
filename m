From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.51 -> 0.3.52
Date: Mon, 09 Nov 2026 09:28:02 +0000
Message-ID: <585330.patch.7410c3f27943@nixpkgs.nixlore.dev>
In-Reply-To: <585330@nixpkgs.nixlore.dev>
References: <585330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585330/commits/7410c3f27943f10c6541f96071e2e1a2f0c811e6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Hackman238/pyExploitDb/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index c0cb0047502c..e094b4324754 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.51";
+  version = "0.3.52";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-5ZX74AKuuUWCxH8ALLQn8epjmrl9E8kJyILvA4aMmAQ=";
+    hash = "sha256-AoH3jzZNGTzAnT/qDYUXSD6Hd1isYK5ToyIwy+1iJiI=";
   };
 
   build-system = [ setuptools ];
