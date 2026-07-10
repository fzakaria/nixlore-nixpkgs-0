From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tilelang: 0.1.11 -> 0.1.12
Date: Fri, 10 Jul 2026 03:32:32 +0000
Message-ID: <540195.patch.4296437f6a8d@nixpkgs.nixlore.dev>
In-Reply-To: <540195@nixpkgs.nixlore.dev>
References: <540195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540195/commits/4296437f6a8d581c4f169dc75cabef9d32809429
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tilelang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
index b08b91d7bf40..4652f432f049 100644
--- a/pkgs/development/python-modules/tilelang/default.nix
+++ b/pkgs/development/python-modules/tilelang/default.nix
@@ -43,7 +43,7 @@
 }:
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "tilelang";
-  version = "0.1.11";
+  version = "0.1.12";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -52,7 +52,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "tilelang";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-C/c99/26/dBnQJYGrZ+NXl1Rqk3bjM2kpkgP/hWkTGE=";
+    hash = "sha256-qmn34YMwLU6j2cpUUh9ms1OqzVI+wIzZtZITNBLQp3k=";
   };
 
   postPatch =
