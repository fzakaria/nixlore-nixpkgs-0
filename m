From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.weasel: 1.0.0 -> 1.0.1
Date: Mon, 26 Oct 2026 23:57:46 +0000
Message-ID: <579443.patch.bba07e6151bc@nixpkgs.nixlore.dev>
In-Reply-To: <579443@nixpkgs.nixlore.dev>
References: <579443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579443/commits/bba07e6151bc406f36ae8295df4a4c0fc0202a04
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/explosion/weasel/compare/release-v1.0.0...release-v1.0.1

Changelog: https://github.com/explosion/weasel/releases/tag/release-v1.0.1
---
 pkgs/development/python-modules/weasel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weasel/default.nix b/pkgs/development/python-modules/weasel/default.nix
index af8cc175d8ee..8ab1d06a296a 100644
--- a/pkgs/development/python-modules/weasel/default.nix
+++ b/pkgs/development/python-modules/weasel/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "weasel";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "weasel";
     tag = "release-v${finalAttrs.version}";
-    hash = "sha256-yiLoLdnDfKby1Ez1hKGL9DxazQto57Zn0DlRmGLurOs=";
+    hash = "sha256-QDGPYu/6+Hdc45F9jH95taQsomzef1COXCGgeJBPx5M=";
   };
 
   build-system = [ setuptools ];
