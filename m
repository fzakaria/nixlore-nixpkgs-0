From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynecil: 4.2.0 -> 4.2.1
Date: Wed, 12 Nov 2025 18:11:08 +0000
Message-ID: <460998.patch.5c373a91c6c1@nixpkgs.nixlore.dev>
In-Reply-To: <460998@nixpkgs.nixlore.dev>
References: <460998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460998/commits/5c373a91c6c115d7a4f9700f3108d47036ba604f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tr4nt0r/pynecil/compare/v4.2.0...v4.2.1

Changelog: https://github.com/tr4nt0r/pynecil/releases/tag/v4.2.1
---
 pkgs/development/python-modules/pynecil/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pynecil/default.nix b/pkgs/development/python-modules/pynecil/default.nix
index a8337331cb16..0e39c26f2e61 100644
--- a/pkgs/development/python-modules/pynecil/default.nix
+++ b/pkgs/development/python-modules/pynecil/default.nix
@@ -14,18 +14,16 @@
 
 buildPythonPackage rec {
   pname = "pynecil";
-  version = "4.2.0";
+  version = "4.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "pynecil";
     tag = "v${version}";
-    hash = "sha256-ZEg5fmSE594YEgcJROOeVqc1reyGlyQiYNoCcfUanrY=";
+    hash = "sha256-nZaWiaEAIsubvSSsJZLQVfpaElWx7WKeRlYK80tUohg=";
   };
 
-  pythonRelaxDeps = [ "aiohttp" ];
-
   build-system = [
     hatch-regex-commit
     hatchling
