From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: 3.15.1 -> 3.16.0
Date: Thu, 05 Nov 2026 19:00:58 +0000
Message-ID: <583742.patch.61fde64beaba@nixpkgs.nixlore.dev>
In-Reply-To: <583742@nixpkgs.nixlore.dev>
References: <583742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583742/commits/61fde64beaba1b09c58fa2da87c88851b79db088
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index c34adc2c4108..c8ff9206ab9f 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -38,7 +38,7 @@
 }:
 
 let
-  version = "3.15.1";
+  version = "3.16.0";
 
   pname = "prometheus";
 
@@ -46,7 +46,7 @@ let
     owner = "prometheus";
     repo = "prometheus";
     tag = "v${version}";
-    hash = "sha256-SVoTlUxUc8d6zjdeZkRN5q4VhoWsFYoUyG6InU2GKJA=";
+    hash = "sha256-vkFloS1cfC3EtqT0Ta0C5SeOqcNxRyYDKtjLPU3YPT8=";
   };
 
   assets = stdenv.mkDerivation (finalAssetsAttrs: {
@@ -65,7 +65,7 @@ let
       inherit (finalAssetsAttrs) pname version src;
       pnpm = pnpm_11;
       fetcherVersion = 4;
-      hash = "sha256-iSnP2zImIBklU/Ejq2NiuAYAo0SCuWtYbsAyTFHuD7Q=";
+      hash = "sha256-39gQDCdBq4QtEEBpZvF4h9AyQduS4lq0tgKLYe+pNUc=";
     };
 
     nativeBuildInputs = [
@@ -113,7 +113,7 @@ buildGoModule (finalAttrs: {
     src
     ;
 
-  vendorHash = "sha256-CUKnKTxXxdSBvE372C3NXMaOkg/A0bgcStOlPMSUc/A=";
+  vendorHash = "sha256-IX7dR1SS/gPTHZ3WJQraMt35SONizf1ZRb8FIk401Ok=";
 
   proxyVendor = true;
 
