From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyoverkiz: 2.2.0 -> 2.2.2
Date: Thu, 15 Oct 2026 08:11:07 +0000
Message-ID: <574352.patch.2efebffceca0@nixpkgs.nixlore.dev>
In-Reply-To: <574352@nixpkgs.nixlore.dev>
References: <574352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574352/commits/2efebffceca09df7c85a56181c9e44541a84091c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iMicknl/python-overkiz-api/compare/v2.2.0...v2.2.2

Changelog: https://github.com/iMicknl/python-overkiz-api/releases/tag/v2.2.2
---
 pkgs/development/python-modules/pyoverkiz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyoverkiz/default.nix b/pkgs/development/python-modules/pyoverkiz/default.nix
index 01066a2c076f..c33d22bcd401 100644
--- a/pkgs/development/python-modules/pyoverkiz/default.nix
+++ b/pkgs/development/python-modules/pyoverkiz/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyoverkiz";
-  version = "2.2.0";
+  version = "2.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iMicknl";
     repo = "python-overkiz-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tyfzOF3ho9ueQFY10WEbJT05DImLs5iOdv5kPgrtY54=";
+    hash = "sha256-wEGD06A4ZzJ6lK4DMeqW/DwAvttGTEfjdRfV6NSv1KA=";
   };
 
   build-system = [ hatchling ];
