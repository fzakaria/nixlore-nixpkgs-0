From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bolt-launcher: 0.22.0 -> 0.23.2
Date: Fri, 04 Sep 2026 17:00:10 +0000
Message-ID: <559959.patch.2bb8cd3c08fd@nixpkgs.nixlore.dev>
In-Reply-To: <559959@nixpkgs.nixlore.dev>
References: <559959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559959/commits/2bb8cd3c08fdaeaf11bfee2c782a9e91e2f9f021
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 97525b2def80..6e392d368d11 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -42,14 +42,14 @@ in
 let
   bolt = stdenv.mkDerivation (finalAttrs: {
     pname = "bolt-launcher";
-    version = "0.22.0";
+    version = "0.23.2";
 
     src = fetchFromCodeberg {
       owner = "AdamCake";
       repo = "Bolt";
       tag = finalAttrs.version;
       fetchSubmodules = true;
-      hash = "sha256-ncmyDav2CmsdDE/nCRmpWuBqutX72vD5/zNO1nvJIlE=";
+      hash = "sha256-cL12ysVp1i60LHsoZOb+NIZUX5LFQbfH6S+BCwqe2r0=";
     };
 
     nativeBuildInputs = [
