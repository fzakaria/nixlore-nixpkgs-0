From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.colorlog: 6.10.1 -> 6.11.0
Date: Mon, 20 Jul 2026 04:08:51 +0000
Message-ID: <543694.patch.809a75c923b7@nixpkgs.nixlore.dev>
In-Reply-To: <543694@nixpkgs.nixlore.dev>
References: <543694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543694/commits/809a75c923b750e33b7c090f34421acf0624e793
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/borntyping/python-colorlog/compare/v6.10.1...v6.11.0

Changelog: https://github.com/borntyping/python-colorlog/releases/tag/v6.11.0
---
 pkgs/development/python-modules/colorlog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colorlog/default.nix b/pkgs/development/python-modules/colorlog/default.nix
index 83397f73215d..88b9aa7e7c6c 100644
--- a/pkgs/development/python-modules/colorlog/default.nix
+++ b/pkgs/development/python-modules/colorlog/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "colorlog";
-  version = "6.10.1";
+  version = "6.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "borntyping";
     repo = "python-colorlog";
     tag = "v${version}";
-    hash = "sha256-vb7OzIVcEIfnhJGpO0DgeEdhL6NCKlrynoNMxNp8Yg4=";
+    hash = "sha256-iRtS2g23gu7LAhOfmRhPISf90lVwC2O+oTiTGaeZlas=";
   };
 
   build-system = [ setuptools ];
