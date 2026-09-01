From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.qca: 2.3.10 -> 2.3.12
Date: Tue, 01 Sep 2026 03:36:55 +0000
Message-ID: <558653.patch.b750943c8e01@nixpkgs.nixlore.dev>
In-Reply-To: <558653@nixpkgs.nixlore.dev>
References: <558653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558653/commits/b750943c8e016057e82c6f5826e698a48f7d5b71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qca/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qca/default.nix b/pkgs/development/libraries/qca/default.nix
index c6fa19a0033f..938b3866bbc5 100644
--- a/pkgs/development/libraries/qca/default.nix
+++ b/pkgs/development/libraries/qca/default.nix
@@ -14,11 +14,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "qca";
-  version = "2.3.10";
+  version = "2.3.12";
 
   src = fetchurl {
     url = "mirror://kde/stable/qca/${version}/qca-${version}.tar.xz";
-    sha256 = "sha256-HFtyLak9VZNlcZImuxIccm7DwNxMZ96jTx5Q5ODRSgI=";
+    sha256 = "sha256-1KKzqgJy1z6gxM0hQJYBd/o03cIDDlmkjs+4DHV1csM=";
   };
 
   buildInputs = [
