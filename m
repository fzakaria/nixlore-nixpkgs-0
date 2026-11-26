From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apkscope: 0.12.0 -> 0.13.0
Date: Thu, 26 Nov 2026 08:47:50 +0000
Message-ID: <593498.patch.2ecceb178f94@nixpkgs.nixlore.dev>
In-Reply-To: <593498@nixpkgs.nixlore.dev>
References: <593498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593498/commits/2ecceb178f94ccae218a26c32ba8ac3496a4ac18
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/suffixing/apkscope/compare/v0.12.0...v0.13.0

Changelog: https://github.com/suffixing/apkscope/releases/tag/v0.13.0
---
 pkgs/by-name/ap/apkscope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apkscope/package.nix b/pkgs/by-name/ap/apkscope/package.nix
index 02badbfe3947..dd798a134969 100644
--- a/pkgs/by-name/ap/apkscope/package.nix
+++ b/pkgs/by-name/ap/apkscope/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "apkscope";
-  version = "0.12.0";
+  version = "0.13.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "suffixing";
     repo = "apkscope";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-alTpsr3RKXuorum9sulfWzHdE1/rANLQSJX+1BvRzSY=";
+    hash = "sha256-81Rm0VIrIA7D+AlPddez3drbEcK869H56Twh5ehcmYA=";
   };
 
-  cargoHash = "sha256-QAjTD1s6DJ5ASgUtVBJcBc1WdLTn+8n3OZYi5isc62g=";
+  cargoHash = "sha256-ka/Qca7Xps/XqR8uP65TmLJw+kG7X2yXIeftsJgUaAs=";
 
   # The upstream vendor was generated on a non-Linux platform
   buildNoDefaultFeatures = true;
