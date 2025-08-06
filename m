From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/75] python3Packages.bless: mark broken
Date: Wed, 06 Aug 2025 20:30:33 +0000
Message-ID: <431577.patch.66a0f4453ab5@nixpkgs.nixlore.dev>
In-Reply-To: <431577@nixpkgs.nixlore.dev>
References: <431577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431577/commits/66a0f4453ab51f768b6fa64ca60ee2e662bea61e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bless/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/bless/default.nix b/pkgs/development/python-modules/bless/default.nix
index e1d6e144c12f..ec238c58e22a 100644
--- a/pkgs/development/python-modules/bless/default.nix
+++ b/pkgs/development/python-modules/bless/default.nix
@@ -47,6 +47,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "bless" ];
 
   meta = with lib; {
+    broken = true; # not compatible with bleak>=1.0 and no maintenance since 2024-03
     description = "Library for creating a BLE Generic Attribute Profile (GATT) server";
     homepage = "https://github.com/kevincar/bless";
     changelog = "https://github.com/kevincar/bless/releases/tag/v${version}";
