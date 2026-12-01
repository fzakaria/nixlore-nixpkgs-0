From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basicswap: 0.19.2 -> 0.19.5
Date: Tue, 01 Dec 2026 15:25:59 +0000
Message-ID: <596148.patch.cc4ebb1709d8@nixpkgs.nixlore.dev>
In-Reply-To: <596148@nixpkgs.nixlore.dev>
References: <596148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596148/commits/cc4ebb1709d8f04764f9997df36f8905c4a04515
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basicswap/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
index c6a5f7babd8d..2e1ed3522a17 100644
--- a/pkgs/by-name/ba/basicswap/package.nix
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -16,8 +16,8 @@ let
     src = fetchFromGitHub {
       owner = "basicswap";
       repo = "secp256k1";
-      rev = "98679b41ab5f03bcc87a0849405de7dc34be04c4";
-      hash = "sha256-09sL1lNMCDM3OfV9oBLubfgUdomhNJ5/pNjeEMViJsI=";
+      rev = "e3b48368345594ab0417cac614ec2e8ef4c12a9f";
+      hash = "sha256-RvEUMgqQTWYwrSKptT5n1JwIIS1MekKDimAVNgIGn4U=";
     };
     configureFlags = old.configureFlags ++ [
       "--enable-build-tests=no"
@@ -34,12 +34,12 @@ let
       secp256k1 = secp256k1_basicswap;
     }).overrideAttrs
       {
-        version = "21.0.4";
+        version = "21.0.6";
         src = fetchFromGitHub {
           owner = "basicswap";
           repo = "coincurve";
-          tag = "basicswap_v0.4";
-          hash = "sha256-Aq/Ni6clM/OtbDK0ALwOTOZBit2bWNzVLfzkBku+X1A=";
+          tag = "basicswap_v0.6";
+          hash = "sha256-KaDXZhPVsv5BHBRcEQ0gcDPndpZCX2rUGzNoQmaILXg=";
         };
         patches = [ ];
       };
@@ -50,20 +50,19 @@ let
       namecoin = namecoind;
       monero = monero-cli;
       wownero = wownero;
-      #TODO: add pivx after it's not broken
     }
   );
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "basicswap";
-  version = "0.19.2";
+  version = "0.19.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "basicswap";
     repo = "basicswap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4bXZ6TE2+dpSLS1DtaxrkwHnUyZ9CmRZXD7jLhF5M7U=";
+    hash = "sha256-RyRgYUOg9U/A8xvuU4naSvmZMuACjiIXpgE8StvdPZQ=";
   };
 
   postPatch = ''
