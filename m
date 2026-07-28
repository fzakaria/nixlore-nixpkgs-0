From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-deprecated: 1.3.1.20260520 -> 1.3.1.20260928
Date: Tue, 28 Jul 2026 13:11:48 +0000
Message-ID: <546682.patch.279d24ea2506@nixpkgs.nixlore.dev>
In-Reply-To: <546682@nixpkgs.nixlore.dev>
References: <546682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546682/commits/279d24ea25064eb94821d30c309b282639380f70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-deprecated/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-deprecated/default.nix b/pkgs/development/python-modules/types-deprecated/default.nix
index 2752f60a592c..70a4990efef7 100644
--- a/pkgs/development/python-modules/types-deprecated/default.nix
+++ b/pkgs/development/python-modules/types-deprecated/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-deprecated";
-  version = "1.3.1.20260520";
+  version = "1.3.1.20260928";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_deprecated";
     inherit (finalAttrs) version;
-    hash = "sha256-TQ2eVSFDLZzogWn7i3k7RdcNjozBp+zVpEZau/g8mrQ=";
+    hash = "sha256-uqlQ0agSXAFeRhTu3Bb7VAGm1BgHWoGuqDMMwms9T/Y=";
   };
 
   postPatch = ''
