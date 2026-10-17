From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bidsschematools: 2.0.0 -> 2.0.1
Date: Sat, 17 Oct 2026 19:21:06 +0000
Message-ID: <575369.patch.565987b0085a@nixpkgs.nixlore.dev>
In-Reply-To: <575369@nixpkgs.nixlore.dev>
References: <575369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575369/commits/565987b0085a9dba384dbeec45e30bb4bf231d1a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bidsschematools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bidsschematools/default.nix b/pkgs/development/python-modules/bidsschematools/default.nix
index fdf1630a5323..3a1f6d03c6ef 100644
--- a/pkgs/development/python-modules/bidsschematools/default.nix
+++ b/pkgs/development/python-modules/bidsschematools/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bidsschematools";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bids-standard";
     repo = "bids-specification";
     tag = "schema-${finalAttrs.version}";
-    hash = "sha256-tcTaESSyVPn/By382I7TAMJGFxugi5qQwnMhcNWGtig=";
+    hash = "sha256-bhlg2IMaU2wclJqtbaUXC2IKgP2vbA6QbJu/zVDKVsc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/tools/schemacode";
