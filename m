From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratspeak: 1.0.25 -> 1.0.34
Date: Mon, 31 Aug 2026 20:01:47 +0000
Message-ID: <558521.patch.a1759d707975@nixpkgs.nixlore.dev>
In-Reply-To: <558521@nixpkgs.nixlore.dev>
References: <558521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558521/commits/a1759d7079750cff83aa7725b1d9c1be079538f6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratspeak/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
index c005a239ab9a..7c2d3d9cf053 100644
--- a/pkgs/by-name/ra/ratspeak/package.nix
+++ b/pkgs/by-name/ra/ratspeak/package.nix
@@ -26,38 +26,38 @@ let
   rsReticulum = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsReticulum";
-    rev = "17e6107aa8fb9a5b0c2cac2f4fe4b68655593bd8";
-    hash = "sha256-0HjeGZ57eiz9z9akc+ESdZLAN+/uR9LyNaMLgYiTPO8=";
+    rev = "1a0a74ad065c3663f634575561e08bfbc838ad9b";
+    hash = "sha256-FTdyMGvO3F+Viu3JQciiHbpiH1CH9WaEpEqW03Xk0JM=";
   };
   rsLXMF = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsLXMF";
-    rev = "393478019b3a076abc7af5f0d2c7b980b3329550";
-    hash = "sha256-uCoU4HtdRy6sB8vi5BtifKFAy0a7FPuHuuRb1EJTJ2c=";
+    rev = "4917620b21a3f57b9b5970450b61fa05b99cc84f";
+    hash = "sha256-8Vp7bCZkud7315Md7USCAdR/d7j6F+f+jJPdjwWhuWQ=";
   };
   rsLXST = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsLXST";
-    rev = "e3f80815bcf1c1d6af1c07135dfe05b6163d596a";
-    hash = "sha256-921xMNdneOTurUoUR5ImPEB8ztfEQLl9jCZY+s9Cjuo=";
+    rev = "df41edab47082976e1c1df1c8c6d4bbd3ce5463a";
+    hash = "sha256-NgsViiZdgKqebSiLeTCoApK1pQNHxnF34qMS0pM21K8=";
   };
   lrgp-rs = fetchFromGitHub {
     owner = "ratspeak";
     repo = "lrgp-rs";
-    rev = "0b55361ebf91c1caa09d5ed8ab88ac0a6d955de6";
-    hash = "sha256-MZGWGCWLc+suHCD9NFV6m8A4EP4pLfogaqm93pMk/ss=";
+    rev = "e933b470b89e7ed9a50ed7bcaffc2bfbb9f30842";
+    hash = "sha256-QYWqCMDqgKHw/K/ybvUkQWi+IoTny/umZMJwSPLoPcA=";
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ratspeak";
-  version = "1.0.25";
+  version = "1.0.34";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ratspeak";
     repo = "Ratspeak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HJH31dAnmSK85AkX+ufvmo+Nmd9X6xmLO06Lys8kces=";
+    hash = "sha256-qvsp6Vnq8uJjMN5CieNP7NKBb+e4XcX2wC7sz3v1Wv0=";
   };
 
   # The app expects the protocol repos next to its own checkout.
@@ -69,7 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     chmod -R u+w rsReticulum rsLXMF rsLXST lrgp-rs
   '';
 
-  cargoHash = "sha256-XumEJazJux0FFLS6qcruaXdOLsZ9hfn8Q/hA9Ot4RzM=";
+  cargoHash = "sha256-4CvEAH7+ndVqOey75BjqHei8L34R30YWriIn651V5IU=";
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
