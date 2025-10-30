From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vegehub: 0.1.25 -> 0.1.26
Date: Thu, 30 Oct 2025 02:39:34 +0000
Message-ID: <456878.patch.1df02b655997@nixpkgs.nixlore.dev>
In-Reply-To: <456878@nixpkgs.nixlore.dev>
References: <456878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456878/commits/1df02b65599769a7be56579dc123aa9cd0b28ca0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Thulrus/VegeHubPyPiLib/compare/V0.1.25...V0.1.26

Changelog: https://github.com/Thulrus/VegeHubPyPiLib/releases/tag/V0.1.26
---
 pkgs/development/python-modules/vegehub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vegehub/default.nix b/pkgs/development/python-modules/vegehub/default.nix
index a110601dbac3..5ec7c0d89948 100644
--- a/pkgs/development/python-modules/vegehub/default.nix
+++ b/pkgs/development/python-modules/vegehub/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "vegehub";
-  version = "0.1.25";
+  version = "0.1.26";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Thulrus";
     repo = "VegeHubPyPiLib";
     tag = "V${version}";
-    hash = "sha256-jdD+vYcnrwPVJhVBVvB7ULcD1KrOudUC2K/agxHLnwY=";
+    hash = "sha256-OrHUT1WchsaoPNFBZn74jpihd8I/R1RB0+KZRKg9Zrs=";
   };
 
   postPatch = ''
