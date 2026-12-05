From: "Tim Steinbach" <tim.steinbach@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniwm: 0.8.0 -> 0.9.0
Date: Sat, 05 Dec 2026 18:02:47 +0000
Message-ID: <598048.patch.bfa5c95de7a1@nixpkgs.nixlore.dev>
In-Reply-To: <598048@nixpkgs.nixlore.dev>
References: <598048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598048/commits/bfa5c95de7a179ee7b4758636819ec06992e282d
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omniwm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
index e4de7bde4b7b..eb1e14f3916f 100644
--- a/pkgs/by-name/om/omniwm/package.nix
+++ b/pkgs/by-name/om/omniwm/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "omniwm";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchurl {
     url = "https://github.com/OmniNull/OmniWM/releases/download/v${finalAttrs.version}/OmniWM-v${finalAttrs.version}.zip";
-    hash = "sha256-b3+z4hHeOoPncrExgAaAyz0g1MY4gRofAhIP0iXwPMc=";
+    hash = "sha256-yASw8mAXBvRs58Ue3xcy1Kjh4R0INDnNnsOZqyqCkVc=";
   };
 
   sourceRoot = "OmniWM.app";
