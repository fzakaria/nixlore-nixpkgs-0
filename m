From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pywizlight: 0.6.3 -> 0.6.4
Date: Mon, 06 Jul 2026 14:02:21 +0000
Message-ID: <538965.patch.0e4cf1c8373b@nixpkgs.nixlore.dev>
In-Reply-To: <538965@nixpkgs.nixlore.dev>
References: <538965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538965/commits/0e4cf1c8373b47e7dbb816ee502fecce897be39e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sbidy/pywizlight/compare/v0.6.3...v0.6.4

Changelog: https://github.com/sbidy/pywizlight/releases/tag/v0.6.4
---
 pkgs/development/python-modules/pywizlight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywizlight/default.nix b/pkgs/development/python-modules/pywizlight/default.nix
index a73fc25d37ba..85cdfb50f2db 100644
--- a/pkgs/development/python-modules/pywizlight/default.nix
+++ b/pkgs/development/python-modules/pywizlight/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pywizlight";
-  version = "0.6.3";
+  version = "0.6.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "sbidy";
     repo = "pywizlight";
     tag = "v${version}";
-    hash = "sha256-rCoWdqvFLSLNBAHeFJ6f9kZpIg4WyE8VJLpmsYl+gJM=";
+    hash = "sha256-ki4X+4s+tM3kIyhA2cxPPzG775Qz9jKFS8/ssUqfHas=";
   };
 
   propagatedBuildInputs = [ click ];
