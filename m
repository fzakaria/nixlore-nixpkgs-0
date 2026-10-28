From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytibber: 0.39.0 -> 0.39.1
Date: Wed, 28 Oct 2026 05:06:38 +0000
Message-ID: <579931.patch.cbe6d1111199@nixpkgs.nixlore.dev>
In-Reply-To: <579931@nixpkgs.nixlore.dev>
References: <579931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579931/commits/cbe6d11111992ad30672019433dd48eb9598ca5d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pyTibber/compare/0.39.0...0.39.1

Changelog: https://github.com/Danielhiversen/pyTibber/releases/tag/0.39.1
---
 pkgs/development/python-modules/pytibber/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytibber/default.nix b/pkgs/development/python-modules/pytibber/default.nix
index f0a0810276b3..2f0c2b76f6d5 100644
--- a/pkgs/development/python-modules/pytibber/default.nix
+++ b/pkgs/development/python-modules/pytibber/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytibber";
-  version = "0.39.0";
+  version = "0.39.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyTibber";
     tag = finalAttrs.version;
-    hash = "sha256-H0j/cXLLvTVy3CVHaU2AO/mBvM3Iti/LFfbPEnEgpxE=";
+    hash = "sha256-Yac69G3ZQfeeZ1NNzlONmXS6buYALMCCCpdVnSU56N8=";
   };
 
   build-system = [ setuptools ];
