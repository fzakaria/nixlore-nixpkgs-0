From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tank-utility: 1.5.0 -> 1.5.1
Date: Thu, 15 Oct 2026 07:34:14 +0000
Message-ID: <574325.patch.0e9ad1151582@nixpkgs.nixlore.dev>
In-Reply-To: <574325@nixpkgs.nixlore.dev>
References: <574325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574325/commits/0e9ad11515822c09edf85997aa00b85c7e9f43ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/krismolendyke/tank-utility/compare/1.5.0...1.5.1

Changelog: https://github.com/krismolendyke/tank-utility/blob/1.5.1/HISTORY.rst
---
 pkgs/development/python-modules/tank-utility/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tank-utility/default.nix b/pkgs/development/python-modules/tank-utility/default.nix
index cd3673865689..b7931ebbd62d 100644
--- a/pkgs/development/python-modules/tank-utility/default.nix
+++ b/pkgs/development/python-modules/tank-utility/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "tank-utility";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "krismolendyke";
     repo = "tank-utility";
     tag = version;
-    hash = "sha256-h9y3X+FSzSFt+bd/chz+x0nocHaKZ8DvreMxAYMs8/E=";
+    hash = "sha256-koLdumixS11J1Ia9aCihQU7XXu0dziNzMkqEQ2LH9o4=";
   };
 
   build-system = [ setuptools_80 ];
