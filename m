From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.types-deprecated: 1.3.1.20260520 -> 1.3.1.20260728
Date: Sun, 23 Aug 2026 23:51:53 +0000
Message-ID: <555900.patch.2e96796e378f@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/2e96796e378f7e65573819b8209f029ef930f03a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-deprecated/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-deprecated/default.nix b/pkgs/development/python-modules/types-deprecated/default.nix
index 2752f60a592c..25c0ea6ab1ed 100644
--- a/pkgs/development/python-modules/types-deprecated/default.nix
+++ b/pkgs/development/python-modules/types-deprecated/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-deprecated";
-  version = "1.3.1.20260520";
+  version = "1.3.1.20260728";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_deprecated";
     inherit (finalAttrs) version;
-    hash = "sha256-TQ2eVSFDLZzogWn7i3k7RdcNjozBp+zVpEZau/g8mrQ=";
+    hash = "sha256-yrg2/c9rV9Pid+YtnXbYpMVWomOf0OkMtVX6DoMA0WQ=";
   };
 
   postPatch = ''
