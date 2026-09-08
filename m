From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysnmp-pyasn1: 1.2.0 -> 2.0.2
Date: Tue, 08 Sep 2026 09:32:14 +0000
Message-ID: <561214.patch.fb6719b1d3a8@nixpkgs.nixlore.dev>
In-Reply-To: <561214@nixpkgs.nixlore.dev>
References: <561214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561214/commits/fb6719b1d3a825d24b3eddecb3fdaa4a525d58c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysnmp-pyasn1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysnmp-pyasn1/default.nix b/pkgs/development/python-modules/pysnmp-pyasn1/default.nix
index 3a179b0045df..77600a340f19 100644
--- a/pkgs/development/python-modules/pysnmp-pyasn1/default.nix
+++ b/pkgs/development/python-modules/pysnmp-pyasn1/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysnmp-pyasn1";
-  version = "1.2.0";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pysnmp";
     repo = "pyasn1";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o+YVlLs0xIKOcpFANGlSSpbK3YGBDDNOdlYvH1OliYM=";
+    hash = "sha256-Xe2Ewkk8YisIGq/ghP+uSKQbdqoLY46NJ/MA0eM2Yk0=";
   };
 
   nativeBuildInputs = [ hatchling ];
