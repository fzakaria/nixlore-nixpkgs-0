From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixoscope: 0-unstable-2026-03-05 -> 0.1.0
Date: Sat, 14 Mar 2026 12:37:30 +0000
Message-ID: <499815.patch.099b27684ecf@nixpkgs.nixlore.dev>
In-Reply-To: <499815@nixpkgs.nixlore.dev>
References: <499815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499815/commits/099b27684ecfc731952f6908f7b252c26bba033f
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixoscope/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nixoscope/package.nix b/pkgs/by-name/ni/nixoscope/package.nix
index 4280080b4540..d88506635a22 100644
--- a/pkgs/by-name/ni/nixoscope/package.nix
+++ b/pkgs/by-name/ni/nixoscope/package.nix
@@ -1,18 +1,19 @@
 {
-  lib,
   fetchFromGitHub,
+  lib,
   python3Packages,
 }:
-python3Packages.buildPythonPackage {
+
+python3Packages.buildPythonPackage rec {
   pname = "nixoscope";
-  version = "0-unstable-2026-03-05";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "giomf";
     repo = "nixoscope";
-    rev = "71de2ff0b4c9376db759a05ad58ace87d2b52ccb";
-    hash = "sha256-5yNGtEWlSAfJcy4X8C3dHQ+4Xaawi6aX20C82bfZxG4=";
+    tag = "v${version}";
+    hash = "sha256-9w5+KgC1daxGZ0BEVX75bKExpdnzik5pFnOPGHLDtiQ=";
   };
 
   build-system = with python3Packages; [
