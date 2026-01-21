From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.viser: 1.0.4 -> 1.0.20
Date: Wed, 21 Jan 2026 17:43:27 +0000
Message-ID: <482364.patch.64b817fa4693@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364/commits/64b817fa469332910274cc0b5e746456a126c9f0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nerfstudio-project/viser/releases/tag/v1.0.20

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/viser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index 032bbd622ae8..169aa0c75566 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -51,14 +51,14 @@
 
 buildPythonPackage rec {
   pname = "viser";
-  version = "1.0.4";
+  version = "1.0.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nerfstudio-project";
     repo = "viser";
     tag = "v${version}";
-    hash = "sha256-AS5D6pco6wzQ414yxvv0K9FB3tfP1BvqigRLJJXDduU=";
+    hash = "sha256-usnvEvuBNPrqRXV7jh0qw1ppmZgAe1CUhAwd/M5CvC0=";
   };
 
   postPatch = ''
