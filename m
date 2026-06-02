From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vsure: 2.6.9 -> 2.7.0
Date: Tue, 02 Jun 2026 18:03:33 +0000
Message-ID: <527236.patch.7e66e944a0f8@nixpkgs.nixlore.dev>
In-Reply-To: <527236@nixpkgs.nixlore.dev>
References: <527236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527236/commits/7e66e944a0f805cb08e6d2326b04eb82af784c5c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/persandstrom/python-verisure#version-history
---
 pkgs/development/python-modules/vsure/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vsure/default.nix b/pkgs/development/python-modules/vsure/default.nix
index 65c2463df0e9..c3fcff7771f5 100644
--- a/pkgs/development/python-modules/vsure/default.nix
+++ b/pkgs/development/python-modules/vsure/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vsure";
-  version = "2.6.9";
+  version = "2.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-BdUQB7usj1UwMS4AewUtaWWTl1otamCviX2MF/+x9ic=";
+    hash = "sha256-Ca5jczYTDWr7bX8vEUX6OGVFKGZWBuok0PNVLvjIZpY=";
   };
 
   build-system = [ setuptools ];
