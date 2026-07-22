From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bidsschematools: 1.2.4 -> 1.2.7
Date: Wed, 22 Jul 2026 19:32:23 +0000
Message-ID: <544659.patch.e91798f66032@nixpkgs.nixlore.dev>
In-Reply-To: <544659@nixpkgs.nixlore.dev>
References: <544659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544659/commits/e91798f66032bbc481a081c0d201cdb42f2a6c9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bidsschematools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bidsschematools/default.nix b/pkgs/development/python-modules/bidsschematools/default.nix
index 9801ed521a9b..63ebcd15bf5c 100644
--- a/pkgs/development/python-modules/bidsschematools/default.nix
+++ b/pkgs/development/python-modules/bidsschematools/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bidsschematools";
-  version = "1.2.4";
+  version = "1.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bids-standard";
     repo = "bids-specification";
     tag = "schema-${finalAttrs.version}";
-    hash = "sha256-imgY2aDSQjS3Yjxv7iq31+qFrOCMXfYdS4Tt8lhMosI=";
+    hash = "sha256-kDX0oZi/X0lsSYtr7mUU+Y+D9EHdXNEZVSfBWLzH0cM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/tools/schemacode";
