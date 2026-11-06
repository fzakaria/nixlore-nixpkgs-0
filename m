From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261101 -> 1.1.2.20261105
Date: Fri, 06 Nov 2026 09:35:20 +0000
Message-ID: <583942.patch.df4f9780a4f5@nixpkgs.nixlore.dev>
In-Reply-To: <583942@nixpkgs.nixlore.dev>
References: <583942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583942/commits/df4f9780a4f52127a3d39761483d3ff2b82772bb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261105-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 567c8912bbe0..0731a96b1865 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261101";
+  version = "1.1.2.20261105";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-H/SajW+udZqQzaI+suly1vKPN4BJ+dHlHfj/w8q/7Yc=";
+    hash = "sha256-n0J4Y1bDZlzso8eBMnBReMZw2X9m1lhkrtXCamdTma0=";
   };
 
   postPatch = ''
