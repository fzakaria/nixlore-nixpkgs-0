From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hoomd-blue: 6.0.0 -> 7.2.0
Date: Sun, 08 Feb 2026 10:25:48 +0000
Message-ID: <488269.patch.9e175f0776f7@nixpkgs.nixlore.dev>
In-Reply-To: <488269@nixpkgs.nixlore.dev>
References: <488269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488269/commits/9e175f0776f7f37ac7961bf177f4faa1fa2f215c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hoomd-blue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
index 056d326d93c3..e99ba83547d4 100644
--- a/pkgs/development/python-modules/hoomd-blue/default.nix
+++ b/pkgs/development/python-modules/hoomd-blue/default.nix
@@ -18,7 +18,7 @@ let
   optionalCmakeBool = name: value: lib.optionals (value != null) [ (lib.cmakeBool name value) ];
 in
 buildPythonPackage rec {
-  version = "6.0.0";
+  version = "7.2.0";
   pname = "hoomd-blue";
   pyproject = false; # Built with cmake
 
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "glotzerlab";
     repo = "hoomd-blue";
     tag = "v${version}";
-    hash = "sha256-dmDBAJU6FxMQXuMO+nE1yzOY1m6/x43eH3USBQNVu8A=";
+    hash = "sha256-7Pa9XRQXIMxXW+ko2fJdZKwChXukTOhrEabADAL2tW0=";
     fetchSubmodules = true;
   };
 
