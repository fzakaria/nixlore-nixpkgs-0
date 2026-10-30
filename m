From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.alibabacloud-rds20140815: 16.0.1 -> 16.1.0
Date: Fri, 30 Oct 2026 09:06:28 +0000
Message-ID: <580881.patch.b0a67b0b2a3e@nixpkgs.nixlore.dev>
In-Reply-To: <580881@nixpkgs.nixlore.dev>
References: <580881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580881/commits/b0a67b0b2a3e972ce4418e9ebdf44af8be669a91
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-rds20140815/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
index 054bf7a13f65..16f8e8630f80 100644
--- a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-rds20140815";
-  version = "16.0.1";
+  version = "16.1.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_rds20140815";
     inherit (finalAttrs) version;
-    hash = "sha256-0r5389UCmIaRueYGBMM6a23wAVgRd5R6Wk77rvvv8H8=";
+    hash = "sha256-yjtYg7UWFTSNEDOQlkcIMVGFXrJQqh3dOQT/8ARzKN8=";
   };
 
   build-system = [ setuptools ];
