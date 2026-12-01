From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tilelang: 0.1.15 -> 0.1.16
Date: Tue, 01 Dec 2026 07:21:52 +0000
Message-ID: <595985.patch.1ca9940c9fec@nixpkgs.nixlore.dev>
In-Reply-To: <595985@nixpkgs.nixlore.dev>
References: <595985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595985/commits/1ca9940c9fecec1e628fee14612c2e946fff2cff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tilelang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
index 32e835fc568d..fe702d309ff1 100644
--- a/pkgs/development/python-modules/tilelang/default.nix
+++ b/pkgs/development/python-modules/tilelang/default.nix
@@ -43,7 +43,7 @@
 }:
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "tilelang";
-  version = "0.1.15";
+  version = "0.1.16";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -51,7 +51,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "tilelang";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-2I1GcoFoinm63K5Ebpw/QiUSjOzvcXkOp880hbNKmuU=";
+    hash = "sha256-IbkmQobPgYEnVl74pXhgd26g474oSsXRZf9fGgemPpc=";
   };
 
   postPatch =
