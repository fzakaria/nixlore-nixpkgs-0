From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python313Packages.scrypt: 0.8.29 -> 0.9.4
Date: Sun, 03 Aug 2025 06:34:29 +0000
Message-ID: <430542.patch.d214d34b9c8b@nixpkgs.nixlore.dev>
In-Reply-To: <430542@nixpkgs.nixlore.dev>
References: <430542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430542/commits/d214d34b9c8b7b2a53399f502a70da4820351dea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/holgern/py-scrypt/compare/refs/tags/v0.8.29...refs/tags/v0.9.4

Changelog: https://github.com/holgern/py-scrypt/releases/tag/v0.9.4
---
 pkgs/development/python-modules/scrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scrypt/default.nix b/pkgs/development/python-modules/scrypt/default.nix
index 431d1e0da634..d85aaa43cb71 100644
--- a/pkgs/development/python-modules/scrypt/default.nix
+++ b/pkgs/development/python-modules/scrypt/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "scrypt";
-  version = "0.8.29";
+  version = "0.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "holgern";
     repo = "py-scrypt";
     tag = "v${version}";
-    hash = "sha256-vO7TLLF+TMp8sr55sLaUWA9erwaHj5YipqchmIX6EOE=";
+    hash = "sha256-4jVXaPD57RMe4ef1PVgZwPGAhEHL3RGlu2DSC6lGuR4=";
   };
 
   build-system = [ setuptools ];
