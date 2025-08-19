From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bleach: 4.6.0 -> 5.0.0
Date: Tue, 19 Aug 2025 05:07:04 +0000
Message-ID: <434905.patch.88d5d6c99347@nixpkgs.nixlore.dev>
In-Reply-To: <434905@nixpkgs.nixlore.dev>
References: <434905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434905/commits/88d5d6c99347b0a5cbf3f1ce1cd00a4a7f40339d
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pui Yong Qing <puiyongqing@gmail.com>
---
 pkgs/by-name/bl/bleachbit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bleachbit/package.nix b/pkgs/by-name/bl/bleachbit/package.nix
index 83fe2c62eb06..d43caf27811f 100644
--- a/pkgs/by-name/bl/bleachbit/package.nix
+++ b/pkgs/by-name/bl/bleachbit/package.nix
@@ -12,13 +12,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "bleachbit";
-  version = "4.6.0";
+  version = "5.0.0";
 
   format = "other";
 
   src = fetchurl {
     url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-UwUphuUeXFy71I+tmKnRH858dPrA2+xDxnG9h26a+kE=";
+    sha256 = "sha256-CU5IW8NVWuPl4PHu6mYpD5mOpRiDq6oZk9pDmuz8PjA=";
   };
 
   nativeBuildInputs = [
