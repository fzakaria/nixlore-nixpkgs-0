From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.asyncwhois: 1.1.14 -> 1.1.15
Date: Sat, 24 Oct 2026 17:21:12 +0000
Message-ID: <578395.patch.218d13c2358e@nixpkgs.nixlore.dev>
In-Reply-To: <578395@nixpkgs.nixlore.dev>
References: <578395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578395/commits/218d13c2358ebf571ee50363bb695291a0a3e533
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pogzyb/asyncwhois/compare/v1.1.14...v1.1.15

Changelog: https://github.com/pogzyb/asyncwhois/releases/tag/v1.1.15
---
 pkgs/development/python-modules/asyncwhois/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncwhois/default.nix b/pkgs/development/python-modules/asyncwhois/default.nix
index ac199c9de7d7..9d71e1f6dd76 100644
--- a/pkgs/development/python-modules/asyncwhois/default.nix
+++ b/pkgs/development/python-modules/asyncwhois/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asyncwhois";
-  version = "1.1.14";
+  version = "1.1.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pogzyb";
     repo = "asyncwhois";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CFrvmPApOyTVrtjhae9rfmAufJTm4l2QCNlwCQwMod4=";
+    hash = "sha256-7GxwAdfYnjeQAdstzrA6SKLbRlJwC9Z6EneFB3MJWMI=";
   };
 
   build-system = [ hatchling ];
