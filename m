From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylamarzocco: 2.4.4 -> 2.5.2
Date: Mon, 05 Oct 2026 11:17:29 +0000
Message-ID: <570471.patch.e5e5ccc96725@nixpkgs.nixlore.dev>
In-Reply-To: <570471@nixpkgs.nixlore.dev>
References: <570471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570471/commits/e5e5ccc96725af0cdbfa1b0811f84d31dce37270
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zweckj/pylamarzocco/compare/v2.4.4...v2.5.2

Changelog: https://github.com/zweckj/pylamarzocco/releases/tag/v2.5.2
---
 pkgs/development/python-modules/pylamarzocco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylamarzocco/default.nix b/pkgs/development/python-modules/pylamarzocco/default.nix
index 8d938b10064f..673da688f8a7 100644
--- a/pkgs/development/python-modules/pylamarzocco/default.nix
+++ b/pkgs/development/python-modules/pylamarzocco/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylamarzocco";
-  version = "2.4.4";
+  version = "2.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "pylamarzocco";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-urKFdze1WRg3lm8W55mn6yUC014P+ZDE2eDeiMQ0PtA=";
+    hash = "sha256-U4YkqrdPTGlvVEvd37bUwtjBiZn+9N1M0eybVhrAVB0=";
   };
 
   build-system = [ setuptools ];
