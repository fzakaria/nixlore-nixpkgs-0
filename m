From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.uploadserver: 6.0.5 -> 6.0.6
Date: Sun, 06 Dec 2026 08:18:08 +0000
Message-ID: <598247.patch.da0c23ef8062@nixpkgs.nixlore.dev>
In-Reply-To: <598247@nixpkgs.nixlore.dev>
References: <598247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598247/commits/da0c23ef8062ec620d38d457b7e675f047227d4a
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uploadserver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uploadserver/default.nix b/pkgs/development/python-modules/uploadserver/default.nix
index c74917220245..919ea134f3ad 100644
--- a/pkgs/development/python-modules/uploadserver/default.nix
+++ b/pkgs/development/python-modules/uploadserver/default.nix
@@ -10,14 +10,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "uploadserver";
-  version = "6.0.5";
+  version = "6.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Densaugeo";
     repo = "uploadserver";
     tag = finalAttrs.version;
-    hash = "sha256-ZsjSjB/o2BEoTtmbNb79k5Ed4MFcvvG+SNgvJbDQudg=";
+    hash = "sha256-opHUbSOz6WyHNkQr17PWRWqn8RBq5H1+qn838XivCXs=";
   };
 
   build-system = [ setuptools ];
