From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 1.14.3 -> 1.14.4
Date: Fri, 20 Feb 2026 07:12:12 +0000
Message-ID: <492384.patch.3b817e7b5fb1@nixpkgs.nixlore.dev>
In-Reply-To: <492384@nixpkgs.nixlore.dev>
References: <492384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492384/commits/3b817e7b5fb1fe11c1cacb234e198cae2fd3308c
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Faugus/faugus-launcher/compare/1.14.3...1.14.4

Changelog: https://github.com/Faugus/faugus-launcher/releases/tag/1.14.4
---
 pkgs/by-name/fa/faugus-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 7c59c4599f48..7baca01ecd52 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -18,14 +18,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "1.14.3";
+  version = "1.14.4";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-etPG5142YMWyHhn2wd/t4fPSW2oonp8qoY7aPAim/LI=";
+    hash = "sha256-rlSoBRchzQIUOklg5E6hX/R2CAmCye4bn7uVpTtyzhg=";
   };
 
   nativeBuildInputs = [
