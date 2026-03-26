From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karate: 1.5.2 -> 2.1.0
Date: Thu, 26 Mar 2026 07:38:59 +0000
Message-ID: <503634.patch.0d8376f90592@nixpkgs.nixlore.dev>
In-Reply-To: <503634@nixpkgs.nixlore.dev>
References: <503634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503634/commits/0d8376f9059265b689ff2df5eddbcf7cc4ac32f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karate/package.nix b/pkgs/by-name/ka/karate/package.nix
index 405f869dc7c3..9fc9eaa9186d 100644
--- a/pkgs/by-name/ka/karate/package.nix
+++ b/pkgs/by-name/ka/karate/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "karate";
-  version = "1.5.2";
+  version = "2.1.0";
 
   src = fetchurl {
     url = "https://github.com/karatelabs/karate/releases/download/v${version}/karate-${version}.jar";
-    sha256 = "sha256-zPR0DGShVMTCRX1vD9GajzeQLCnTKqxOIwEuCoeGFL4=";
+    sha256 = "sha256-ImFhqjBMYXREOZ+0j0IIARmtNQpCf71m2nUxZQusKKo=";
   };
   dontUnpack = true;
 
