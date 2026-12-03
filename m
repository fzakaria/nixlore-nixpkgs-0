From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bacpypes3: 0.1.0 -> 0.1.1
Date: Thu, 03 Dec 2026 08:56:13 +0000
Message-ID: <596998.patch.92931465a553@nixpkgs.nixlore.dev>
In-Reply-To: <596998@nixpkgs.nixlore.dev>
References: <596998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596998/commits/92931465a55369fd12395f373994a7467e90169a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JoelBender/bacpypes3/compare/v0.1.0...v0.1.1

Changelog: https://github.com/JoelBender/bacpypes3/releases/tag/v0.1.1
---
 pkgs/development/python-modules/bacpypes3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bacpypes3/default.nix b/pkgs/development/python-modules/bacpypes3/default.nix
index f1366cf136b5..c7a11688ce11 100644
--- a/pkgs/development/python-modules/bacpypes3/default.nix
+++ b/pkgs/development/python-modules/bacpypes3/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bacpypes3";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JoelBender";
     repo = "bacpypes3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tuy1AQg5HyFX1FzihvxlJqoFuhpeQ7+mHVIMzlnGOq8=";
+    hash = "sha256-rFNNGxUdIVxg9krWCTAEyh3/V15H4Yyq717N5S8o+SU=";
   };
 
   build-system = [ hatchling ];
