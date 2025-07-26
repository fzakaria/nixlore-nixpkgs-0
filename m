From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whool: 1.2 -> 1.3
Date: Sat, 26 Jul 2025 23:31:28 +0000
Message-ID: <428725.patch.551d78b90b93@nixpkgs.nixlore.dev>
In-Reply-To: <428725@nixpkgs.nixlore.dev>
References: <428725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428725/commits/551d78b90b93022f7a3afcb6725d9a6d56c73273
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whool/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/whool/default.nix b/pkgs/development/python-modules/whool/default.nix
index 50e860e89b51..2d040d4dcf72 100644
--- a/pkgs/development/python-modules/whool/default.nix
+++ b/pkgs/development/python-modules/whool/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "whool";
-  version = "1.2";
+  version = "1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sbidoul";
     repo = "whool";
     tag = "v${version}";
-    hash = "sha256-uIHtygDeFbtIZLn0YwGzAHD7B+EZQ3JAovuNMZ5YMxc=";
+    hash = "sha256-vY7MPTBjNy3LY29k0MjMDnPiU7l9lUvPvTCrji8A5Cw=";
   };
 
   build-system = [ hatch-vcs ];
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   meta = {
     description = "Standards-compliant Python build backend to package Odoo addons";
     homepage = "https://github.com/sbidoul/whool";
-    changelog = "https://github.com/sbidoul/whool/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/sbidoul/whool/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.yajo ];
   };
