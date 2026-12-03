From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.pywizlight: 0.6.3 -> 0.6.7
Date: Thu, 03 Dec 2026 01:25:52 +0000
Message-ID: <596878.patch.0df1bf733c1a@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/0df1bf733c1a0b9526f96d218ec259af9cd11e42
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sbidy/pywizlight/compare/v0.6.3...v0.6.7

Changelog: https://github.com/sbidy/pywizlight/releases/tag/v0.6.7
---
 pkgs/development/python-modules/pywizlight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywizlight/default.nix b/pkgs/development/python-modules/pywizlight/default.nix
index 5b5307a02ca8..c01a369417fe 100644
--- a/pkgs/development/python-modules/pywizlight/default.nix
+++ b/pkgs/development/python-modules/pywizlight/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pywizlight";
-  version = "0.6.3";
+  version = "0.6.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sbidy";
     repo = "pywizlight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rCoWdqvFLSLNBAHeFJ6f9kZpIg4WyE8VJLpmsYl+gJM=";
+    hash = "sha256-pgN+iEiAoK55wviZkecpOzoWJ3dL+/U+z8TSffTt//M=";
   };
 
   build-system = [ setuptools ];
