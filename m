From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.52 -> 0.3.53
Date: Mon, 16 Nov 2026 09:48:08 +0000
Message-ID: <588945.patch.151a7d0d054d@nixpkgs.nixlore.dev>
In-Reply-To: <588945@nixpkgs.nixlore.dev>
References: <588945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588945/commits/151a7d0d054d0e49229d8378bf413ae161d99bcc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Hackman238/pyExploitDb/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index e094b4324754..0dba52a9074d 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.52";
+  version = "0.3.53";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-AoH3jzZNGTzAnT/qDYUXSD6Hd1isYK5ToyIwy+1iJiI=";
+    hash = "sha256-+rCpxrecOWf37h6i6xGMDdR/keUhOdUZ9J58Qs6xgLY=";
   };
 
   build-system = [ setuptools ];
