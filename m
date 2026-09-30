From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyoverkiz: 2.1.1 -> 2.2.0
Date: Wed, 30 Sep 2026 10:48:20 +0000
Message-ID: <568581.patch.d714d704f226@nixpkgs.nixlore.dev>
In-Reply-To: <568581@nixpkgs.nixlore.dev>
References: <568581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568581/commits/d714d704f226680d373b0bd80135ef3b86ed59cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iMicknl/python-overkiz-api/compare/v2.1.1...v2.2.0

Changelog: https://github.com/iMicknl/python-overkiz-api/releases/tag/v2.2.0
---
 pkgs/development/python-modules/pyoverkiz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyoverkiz/default.nix b/pkgs/development/python-modules/pyoverkiz/default.nix
index 667e2f62cfd9..01066a2c076f 100644
--- a/pkgs/development/python-modules/pyoverkiz/default.nix
+++ b/pkgs/development/python-modules/pyoverkiz/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyoverkiz";
-  version = "2.1.1";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iMicknl";
     repo = "python-overkiz-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f43f1PNdCK8aJDQ4IsiTsHBAjOYSTY19N9Rt8WYCOys=";
+    hash = "sha256-tyfzOF3ho9ueQFY10WEbJT05DImLs5iOdv5kPgrtY54=";
   };
 
   build-system = [ hatchling ];
