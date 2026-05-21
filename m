From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyjson5: 2.0.0 -> 2.0.1
Date: Thu, 21 May 2026 07:35:03 +0000
Message-ID: <522510.patch.a1b0133fb255@nixpkgs.nixlore.dev>
In-Reply-To: <522510@nixpkgs.nixlore.dev>
References: <522510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522510/commits/a1b0133fb2556f33de27e05f7508375e93edcd86
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kijewski/pyjson5/compare/v2.0.0...v2.0.1

Changelog: https://github.com/Kijewski/pyjson5/blob/v2.0.1/CHANGELOG.md
---
 pkgs/development/python-modules/pyjson5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyjson5/default.nix b/pkgs/development/python-modules/pyjson5/default.nix
index 9366b0c5ff66..bfe65a44282c 100644
--- a/pkgs/development/python-modules/pyjson5/default.nix
+++ b/pkgs/development/python-modules/pyjson5/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyjson5";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kijewski";
     repo = "pyjson5";
     tag = "v${version}";
-    hash = "sha256-vHO354ZjaQirOWavfaDvenE+MLQLhWF3bCHa5Z1NNXg=";
+    hash = "sha256-SonObL4watru9+YDiw4K7Mo5BOKWmhp1R/IZ54H9Db0=";
     fetchSubmodules = true;
   };
 
