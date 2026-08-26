From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncwhois: 1.1.13 -> 1.1.14
Date: Wed, 26 Aug 2026 12:39:22 +0000
Message-ID: <556724.patch.7e34beb6ab0f@nixpkgs.nixlore.dev>
In-Reply-To: <556724@nixpkgs.nixlore.dev>
References: <556724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556724/commits/7e34beb6ab0f10be46e38c58ab042b89e28a8f5e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pogzyb/asyncwhois/compare/v1.1.13...v1.1.14

Changelog: https://github.com/pogzyb/asyncwhois/releases/tag/v1.1.14
---
 pkgs/development/python-modules/asyncwhois/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncwhois/default.nix b/pkgs/development/python-modules/asyncwhois/default.nix
index c7038c111910..ac199c9de7d7 100644
--- a/pkgs/development/python-modules/asyncwhois/default.nix
+++ b/pkgs/development/python-modules/asyncwhois/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asyncwhois";
-  version = "1.1.13";
+  version = "1.1.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pogzyb";
     repo = "asyncwhois";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZokAOqnHmCNzMV45ZuniU0Bt36O+Kd29KK3FOOSpdFo=";
+    hash = "sha256-CFrvmPApOyTVrtjhae9rfmAufJTm4l2QCNlwCQwMod4=";
   };
 
   build-system = [ hatchling ];
