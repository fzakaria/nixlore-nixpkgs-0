From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlmmj: 1.5.0 -> 1.8.0
Date: Mon, 12 Jan 2026 18:34:57 +0000
Message-ID: <479444.patch.ca81f1efa988@nixpkgs.nixlore.dev>
In-Reply-To: <479444@nixpkgs.nixlore.dev>
References: <479444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479444/commits/ca81f1efa98827a29df962fc17be556fcb60b2f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlmmj/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ml/mlmmj/package.nix b/pkgs/by-name/ml/mlmmj/package.nix
index 6050bb0eca0e..33dc488f50d4 100644
--- a/pkgs/by-name/ml/mlmmj/package.nix
+++ b/pkgs/by-name/ml/mlmmj/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mlmmj";
-  version = "1.5.0";
+  version = "1.8.0";
 
   src = fetchFromCodeberg {
     owner = "mlmmj";
     repo = "mlmmj";
     tag = "RELEASE_" + lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
-    hash = "sha256-kAo04onxVve3kCaM4h1APsjs3C4iePabkBFJeqvnPxo=";
+    hash = "sha256-f1SiqAzFw+uu3GqsxWNCJVh5hvlbezhUFTH0YFMgUx8=";
   };
 
   nativeBuildInputs = [
