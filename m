From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bidsschematools: 1.2.7 -> 2.0.0
Date: Mon, 05 Oct 2026 00:44:23 +0000
Message-ID: <570332.patch.c5c08c696326@nixpkgs.nixlore.dev>
In-Reply-To: <570332@nixpkgs.nixlore.dev>
References: <570332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570332/commits/c5c08c696326c96a21cc19b6bf8b64cb1d9d7ae2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bidsschematools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bidsschematools/default.nix b/pkgs/development/python-modules/bidsschematools/default.nix
index 63ebcd15bf5c..fdf1630a5323 100644
--- a/pkgs/development/python-modules/bidsschematools/default.nix
+++ b/pkgs/development/python-modules/bidsschematools/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bidsschematools";
-  version = "1.2.7";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bids-standard";
     repo = "bids-specification";
     tag = "schema-${finalAttrs.version}";
-    hash = "sha256-kDX0oZi/X0lsSYtr7mUU+Y+D9EHdXNEZVSfBWLzH0cM=";
+    hash = "sha256-tcTaESSyVPn/By382I7TAMJGFxugi5qQwnMhcNWGtig=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/tools/schemacode";
