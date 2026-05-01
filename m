From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.indevolt-api: 1.6.0 -> 1.6.5
Date: Fri, 01 May 2026 15:41:20 +0000
Message-ID: <515508.patch.16bd430da4b8@nixpkgs.nixlore.dev>
In-Reply-To: <515508@nixpkgs.nixlore.dev>
References: <515508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515508/commits/16bd430da4b803f070c4e25996bf17a0b052884f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Xirt/indevolt-api/compare/v1.6.0...v1.6.5
Changelog: https://github.com/Xirt/indevolt-api/releases/tag/v1.6.5
---
 pkgs/development/python-modules/indevolt-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/indevolt-api/default.nix b/pkgs/development/python-modules/indevolt-api/default.nix
index e7d58bb2ba09..018781a486cd 100644
--- a/pkgs/development/python-modules/indevolt-api/default.nix
+++ b/pkgs/development/python-modules/indevolt-api/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "indevolt-api";
-  version = "1.6.0";
+  version = "1.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Xirt";
     repo = "indevolt-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VoRRP00nhexkfowT2dOUOMUPiTevwb8rGIWg2pv8woU=";
+    hash = "sha256-Fhi9+6nWt7upUuA045SwPCwWevZDZTWnTiTBHsaR9W4=";
   };
 
   build-system = [ setuptools ];
