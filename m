From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] stardust-xr-flatland: 0.51.1 -> 0.52.0
Date: Wed, 21 Oct 2026 20:51:46 +0000
Message-ID: <577010.patch.956b352a139a@nixpkgs.nixlore.dev>
In-Reply-To: <577010@nixpkgs.nixlore.dev>
References: <577010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577010/commits/956b352a139a04990f13838c92545b7cba286578
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-flatland/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-flatland/package.nix b/pkgs/by-name/st/stardust-xr-flatland/package.nix
index a9061a2dc8a5..a79a341ce718 100644
--- a/pkgs/by-name/st/stardust-xr-flatland/package.nix
+++ b/pkgs/by-name/st/stardust-xr-flatland/package.nix
@@ -7,20 +7,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-flatland";
-  version = "0.51.1";
+  version = "0.52.0";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "flatland";
     tag = finalAttrs.version;
-    hash = "sha256-Gp2r6PJiyNb+augDwS/vGPJfwb5U6pVYgSyhS9QlggY=";
+    hash = "sha256-vr0rAHyykVmKg6a7D2PGaQAu8FmgI2lgpmaFEwpvpxg=";
   };
 
   patches = [ ./fix-reify-test-signature.patch ];
 
   env.STARDUST_RES_PREFIXES = "${finalAttrs.src}/res";
 
-  cargoHash = "sha256-2LT/Szwzs83Poe7BojmUFh9yyUEhSgHmBR5QaO/BE4g=";
+  cargoHash = "sha256-iNvDxgRjvyql76064MQtTDxXiG6rlqBpCVkQB2nqUQU=";
 
   __structuredAttrs = true;
 
