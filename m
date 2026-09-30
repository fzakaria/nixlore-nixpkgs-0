From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyweatherflowudp: 1.6.1 -> 1.6.3
Date: Wed, 30 Sep 2026 10:48:07 +0000
Message-ID: <568580.patch.2ea142e3a836@nixpkgs.nixlore.dev>
In-Reply-To: <568580@nixpkgs.nixlore.dev>
References: <568580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568580/commits/2ea142e3a836271818ff0e807e4c5f019e0fc0c6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/briis/pyweatherflowudp/compare/1.6.1...1.6.3

Changelog: https://github.com/briis/pyweatherflowudp/blob/1.6.3/CHANGELOG.md
---
 pkgs/development/python-modules/pyweatherflowudp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyweatherflowudp/default.nix b/pkgs/development/python-modules/pyweatherflowudp/default.nix
index e6b8596bb55f..c6b2313bbc7c 100644
--- a/pkgs/development/python-modules/pyweatherflowudp/default.nix
+++ b/pkgs/development/python-modules/pyweatherflowudp/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyweatherflowudp";
-  version = "1.6.1";
+  version = "1.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "briis";
     repo = "pyweatherflowudp";
     tag = finalAttrs.version;
-    hash = "sha256-79AfUVd+UuAYIkb+wTU6JvV/sASXha4LDG1BQk/ihs0=";
+    hash = "sha256-9qpbLDoDDFGe3rIbiMuKd7LgspxTwCmZBhtQYvaxlZE=";
   };
 
   build-system = [
