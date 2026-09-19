From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.electrum-ecc: 0.0.7 -> 0.0.8
Date: Sat, 19 Sep 2026 19:07:22 +0000
Message-ID: <565016.patch.d20964e85ebe@nixpkgs.nixlore.dev>
In-Reply-To: <565016@nixpkgs.nixlore.dev>
References: <565016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565016/commits/d20964e85ebeaa1d62bcfcfd193aa7f1ff7b7772
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/electrum-ecc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/electrum-ecc/default.nix b/pkgs/development/python-modules/electrum-ecc/default.nix
index 37db42c2a6a4..daa8c827dbd1 100644
--- a/pkgs/development/python-modules/electrum-ecc/default.nix
+++ b/pkgs/development/python-modules/electrum-ecc/default.nix
@@ -19,14 +19,14 @@ let
 in
 buildPythonPackage rec {
   pname = "electrum-ecc";
-  version = "0.0.7";
+  version = "0.0.8";
   pyproject = true;
   build-system = [ setuptools ];
 
   src = fetchPypi {
     pname = "electrum_ecc";
     inherit version;
-    hash = "sha256-7UE04dv/D9gwInZMasyXoCzeNRKSfXxB9NSLmgbpH7I=";
+    hash = "sha256-lIaad94o7nm39+l0r1wgs5K5SZBYgKiyZQTiggJkQQY=";
   };
 
   env = {
