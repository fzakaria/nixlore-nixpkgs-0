From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: 3.15.0 -> 3.15.1
Date: Sun, 25 Oct 2026 04:19:02 +0000
Message-ID: <578622.patch.42e7c6a4466e@nixpkgs.nixlore.dev>
In-Reply-To: <578622@nixpkgs.nixlore.dev>
References: <578622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578622/commits/42e7c6a4466e9e8336b8a0336542774c218c8ddb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index 37de166e1300..c34adc2c4108 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -38,7 +38,7 @@
 }:
 
 let
-  version = "3.15.0";
+  version = "3.15.1";
 
   pname = "prometheus";
 
@@ -46,7 +46,7 @@ let
     owner = "prometheus";
     repo = "prometheus";
     tag = "v${version}";
-    hash = "sha256-H0VkirdEVWoFxg86g8utf6EuCSH3pHD8iuHg6y0xOZE=";
+    hash = "sha256-SVoTlUxUc8d6zjdeZkRN5q4VhoWsFYoUyG6InU2GKJA=";
   };
 
   assets = stdenv.mkDerivation (finalAssetsAttrs: {
@@ -113,7 +113,7 @@ buildGoModule (finalAttrs: {
     src
     ;
 
-  vendorHash = "sha256-ax/uL+fR0dGOiEMQfEzYPh+437i6sUGFmBEBfENbEqI=";
+  vendorHash = "sha256-CUKnKTxXxdSBvE372C3NXMaOkg/A0bgcStOlPMSUc/A=";
 
   proxyVendor = true;
 
