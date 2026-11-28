From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pysigma: 2.1.0 -> 2.1.2
Date: Sat, 28 Nov 2026 08:43:03 +0000
Message-ID: <594503.patch.6fadc2a7b359@nixpkgs.nixlore.dev>
In-Reply-To: <594503@nixpkgs.nixlore.dev>
References: <594503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594503/commits/6fadc2a7b35980db45fef2e406fb97df32e0cb68
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SigmaHQ/pySigma/compare/v2.1.0...v2.1.2

Changelog: https://github.com/SigmaHQ/pySigma/releases/tag/v2.1.2
---
 pkgs/development/python-modules/pysigma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma/default.nix b/pkgs/development/python-modules/pysigma/default.nix
index 05e97fdbd78b..974da2938e77 100644
--- a/pkgs/development/python-modules/pysigma/default.nix
+++ b/pkgs/development/python-modules/pysigma/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma";
-  version = "2.1.0";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g3oUFDYMao9NIzPEvhvWM9sFirbiiHNX771QbFqthgw=";
+    hash = "sha256-Jg2ESiZCCsA1JJZPypCARgU/7U8cm0wnofZyb1QLVfM=";
   };
 
   pythonRelaxDeps = [ "types-pyyaml" ];
