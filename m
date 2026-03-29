From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundtouch: 2.4.0 -> 2.4.1
Date: Sun, 29 Mar 2026 21:51:35 +0000
Message-ID: <504823.patch.c16fea9abd72@nixpkgs.nixlore.dev>
In-Reply-To: <504823@nixpkgs.nixlore.dev>
References: <504823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504823/commits/c16fea9abd7232fe974444c76b64dbf367300e69
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://codeberg.org/soundtouch/soundtouch/compare/2.4.0...2.4.1
---
 pkgs/by-name/so/soundtouch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soundtouch/package.nix b/pkgs/by-name/so/soundtouch/package.nix
index 911006b124db..5042f9087517 100644
--- a/pkgs/by-name/so/soundtouch/package.nix
+++ b/pkgs/by-name/so/soundtouch/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soundtouch";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromCodeberg {
     owner = "soundtouch";
     repo = "soundtouch";
     rev = finalAttrs.version;
-    hash = "sha256-7JUBAFURKtPCZrcKqL1rOLdsYMd7kGe7wY0JUl2XPvw=";
+    hash = "sha256-srSeFykj6jxAO2OaFCgA8J7SbD2REOKtRp3V17bCFQI=";
   };
 
   nativeBuildInputs = [
