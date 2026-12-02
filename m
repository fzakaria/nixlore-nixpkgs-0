From: "Kira Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.casaconfig: 1.5.0 -> 1.5.2
Date: Wed, 02 Dec 2026 21:07:31 +0000
Message-ID: <596804.patch.8a38d28497fb@nixpkgs.nixlore.dev>
In-Reply-To: <596804@nixpkgs.nixlore.dev>
References: <596804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596804/commits/8a38d28497fb3b09bef9c6145cf0df9f34e17e31
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/casangi/casaconfig/releases/tag/v1.5.2-2
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/casaconfig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/casaconfig/default.nix b/pkgs/development/python-modules/casaconfig/default.nix
index ffb729d80fdb..3a7c67f08d4d 100644
--- a/pkgs/development/python-modules/casaconfig/default.nix
+++ b/pkgs/development/python-modules/casaconfig/default.nix
@@ -7,13 +7,13 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "casaconfig";
-  version = "1.5.0";
+  version = "1.5.2";
 
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-/O0rzef1Yqn+ezjTWfe1oRIh6FyU1W3Ev9tuXldukys=";
+    hash = "sha256-Xvg+d8ytsEQFq+y7wggJkl8Q+45bmrCY/vTroXijJKw=";
   };
 
   build-system = [ setuptools ];
