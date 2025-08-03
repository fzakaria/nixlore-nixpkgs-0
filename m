From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python313Packages.scrypt: 0.8.27 -> 0.8.29
Date: Sun, 03 Aug 2025 06:34:26 +0000
Message-ID: <430542.patch.60578704388a@nixpkgs.nixlore.dev>
In-Reply-To: <430542@nixpkgs.nixlore.dev>
References: <430542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430542/commits/60578704388a4d144dbfd4e1fb4addc2c07b88e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/holgern/py-scrypt/compare/refs/tags/v0.8.27...refs/tags/v0.8.29

Changelog: https://github.com/holgern/py-scrypt/releases/tag/v0.8.29
---
 pkgs/development/python-modules/scrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scrypt/default.nix b/pkgs/development/python-modules/scrypt/default.nix
index df3ad53ff9cb..431d1e0da634 100644
--- a/pkgs/development/python-modules/scrypt/default.nix
+++ b/pkgs/development/python-modules/scrypt/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "scrypt";
-  version = "0.8.27";
+  version = "0.8.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "holgern";
     repo = "py-scrypt";
     tag = "v${version}";
-    hash = "sha256-r5tXRq4VFieqw3Plx6W5imDIeGIldW1BREdm6/Kav3M=";
+    hash = "sha256-vO7TLLF+TMp8sr55sLaUWA9erwaHj5YipqchmIX6EOE=";
   };
 
   build-system = [ setuptools ];
