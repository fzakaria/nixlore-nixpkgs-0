From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pynintendoparental: 1.1.3 -> 2.0.0
Date: Mon, 10 Nov 2025 04:21:55 +0000
Message-ID: <460246.patch.9fbda3fe80c0@nixpkgs.nixlore.dev>
In-Reply-To: <460246@nixpkgs.nixlore.dev>
References: <460246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460246/commits/9fbda3fe80c0971179931b636a3038544a51aaf3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pantherale0/pynintendoparental/compare/1.1.3...2.0.0

Changelog: https://github.com/pantherale0/pynintendoparental/releases/tag/2.0.0
---
 .../python-modules/pynintendoparental/default.nix           | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynintendoparental/default.nix b/pkgs/development/python-modules/pynintendoparental/default.nix
index a3c81a46cfdf..6605149a778d 100644
--- a/pkgs/development/python-modules/pynintendoparental/default.nix
+++ b/pkgs/development/python-modules/pynintendoparental/default.nix
@@ -3,26 +3,28 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  pynintendoauth,
   python-dotenv,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pynintendoparental";
-  version = "1.1.3";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pantherale0";
     repo = "pynintendoparental";
     tag = version;
-    hash = "sha256-mH34BcbK3qyB2sAmVyAQz6GhI+xWAdRHagZzLVI9gr8=";
+    hash = "sha256-LtIMWh4igyrZ5WQQ9ylv6NRrHAJdGq0FONw4SdH0hYI=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
+    pynintendoauth
   ];
 
   pythonImportsCheck = [ "pynintendoparental" ];
