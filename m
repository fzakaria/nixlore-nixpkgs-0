From: "HypnoticOcelot" <57046530+RealHypnoticOcelot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itch: 26.13.0 -> 26.22.0
Date: Wed, 09 Dec 2026 15:28:19 +0000
Message-ID: <599879.patch.4f50d5e8661a@nixpkgs.nixlore.dev>
In-Reply-To: <599879@nixpkgs.nixlore.dev>
References: <599879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599879/commits/4f50d5e8661a96f5201a56c3dc6f34a88fa9d1d5
X-GitHub-Login: RealHypnoticOcelot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itch/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/it/itch/package.nix b/pkgs/by-name/it/itch/package.nix
index c9a14712a105..86071fe281d8 100644
--- a/pkgs/by-name/it/itch/package.nix
+++ b/pkgs/by-name/it/itch/package.nix
@@ -12,12 +12,12 @@
 }:
 
 let
-  version = "26.13.0";
+  version = "26.22.0";
 
   itch-setup = fetchzip {
-    url = "https://broth.itch.zone/itch-setup/linux-amd64/1.29.0/archive.zip";
+    url = "https://broth.itch.zone/itch-setup/linux-amd64/1.31.0/archive.zip";
     stripRoot = false;
-    hash = "sha256-T4xvso3jJ9XsiG7QTpYdcvcClg2ejbGS4R/+goaHl18=";
+    hash = "sha256-VMwDPcoZ5+oChD4ftl4Tj+dSmwu2X0AZV0uTRHmZib4=";
   };
 
   sparseCheckout = "/release/images/itch-icons";
@@ -26,7 +26,7 @@ let
       owner = "itchio";
       repo = "itch";
       rev = "v${version}";
-      hash = "sha256-v/2y9F+uigGaVsEy4gaa7WGTByW1wqYosti6AEOsaQQ=";
+      hash = "sha256-cd2Mhpa4+moRDyyxUXdpK8ghyoIXGUzb+w/VXkMPwbA=";
       sparseCheckout = [ sparseCheckout ];
     }
     + sparseCheckout;
@@ -38,7 +38,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchzip {
     url = "https://github.com/itchio/itch/releases/download/v${finalAttrs.version}/itch-v${finalAttrs.version}-linux-amd64.tar.gz";
     stripRoot = false;
-    hash = "sha256-//QA4aW9uwZ/yhKf1xJRthj36YqfXuu/6yU1yGXQeFo=";
+    hash = "sha256-thje9qhdG+WuZs8HD9Fvq+sdIRh69bcaZwnZocJntmc=";
   };
 
   nativeBuildInputs = [
