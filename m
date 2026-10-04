From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.binwalk3: 3.1.3 -> 3.2.0
Date: Sun, 04 Oct 2026 14:36:10 +0000
Message-ID: <570166.patch.037e0ab116aa@nixpkgs.nixlore.dev>
In-Reply-To: <570166@nixpkgs.nixlore.dev>
References: <570166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570166/commits/037e0ab116aabb31c43248bdeeb7ce0a04a6bbb7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ZachFlint/Binwalk3/blob/master/CHANGELOG.md
---
 pkgs/development/python-modules/binwalk3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/binwalk3/default.nix b/pkgs/development/python-modules/binwalk3/default.nix
index 7f7538d283dd..aa1320636b1a 100644
--- a/pkgs/development/python-modules/binwalk3/default.nix
+++ b/pkgs/development/python-modules/binwalk3/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "binwalk3";
-  version = "3.1.3";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Ro1HkQGg6BBu2nm5IfpWiu8XESCCQI/XOsvWLeoonQI=";
+    hash = "sha256-qTDEDGnR+ivRuy7zsqrs/cP0bECvox0t/D3zWYquWmg=";
   };
 
   build-system = [ setuptools ];
