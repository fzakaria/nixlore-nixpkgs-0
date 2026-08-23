From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python3Packages.oras: 0.2.42 -> 0.2.43
Date: Sun, 23 Aug 2026 23:51:27 +0000
Message-ID: <555900.patch.729fcd8f1085@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/729fcd8f10858bf89c4e179bd4a4e6b37706c17d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oras-project/oras-py/compare/0.2.42...0.2.43

Changelog: https://github.com/oras-project/oras-py/blob/0.2.43/CHANGELOG.md
---
 pkgs/development/python-modules/oras/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oras/default.nix b/pkgs/development/python-modules/oras/default.nix
index 4a6f9427e777..49c25e489b79 100644
--- a/pkgs/development/python-modules/oras/default.nix
+++ b/pkgs/development/python-modules/oras/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oras";
-  version = "0.2.42";
+  version = "0.2.43";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oras-project";
     repo = "oras-py";
     tag = finalAttrs.version;
-    hash = "sha256-fuDvhz7dTsPM1AZkPUUgalXUnslAKqTXplslbOUjS/I=";
+    hash = "sha256-PcVRVCmAWhZ2i7kURwa83gO07chN4jVNUoR8e1vgi4s=";
   };
 
   build-system = [ setuptools ];
