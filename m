From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opower: 0.22.4 -> 0.23.1
Date: Mon, 09 Nov 2026 09:27:05 +0000
Message-ID: <585324.patch.31ba8351a68e@nixpkgs.nixlore.dev>
In-Reply-To: <585324@nixpkgs.nixlore.dev>
References: <585324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585324/commits/31ba8351a68e203f468c0eb33557ba8c496eae7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tronikos/opower/compare/v0.22.4...v0.23.1

Changelog: https://github.com/tronikos/opower/releases/tag/v0.23.1
---
 pkgs/development/python-modules/opower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opower/default.nix b/pkgs/development/python-modules/opower/default.nix
index fbc5c641314b..102169e82009 100644
--- a/pkgs/development/python-modules/opower/default.nix
+++ b/pkgs/development/python-modules/opower/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opower";
-  version = "0.22.4";
+  version = "0.23.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "opower";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-czBgk7Qi6Xn5DKwm1e9xm2F4m0wjJR4tGpwcXc7Wa9Q=";
+    hash = "sha256-4ziPs2ewGuYBG1NQfCY7B9n666TWJB/zyfSResnn56E=";
   };
 
   build-system = [ setuptools ];
