From: "sharno" <sharnoby3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handy: 0.9.1 -> 0.9.5
Date: Thu, 27 Aug 2026 04:41:07 +0000
Message-ID: <556912.patch.f44044b62563@nixpkgs.nixlore.dev>
In-Reply-To: <556912@nixpkgs.nixlore.dev>
References: <556912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556912/commits/f44044b62563461ebcea3ef18b4a5878d13d2ed1
X-GitHub-Login: sharno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handy/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
index d6bb5d4b53f7..20fc16a16db0 100644
--- a/pkgs/by-name/ha/handy/package.nix
+++ b/pkgs/by-name/ha/handy/package.nix
@@ -55,7 +55,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "handy";
-  version = "0.9.1";
+  version = "0.9.5";
 
   __structuredAttrs = true;
 
@@ -63,11 +63,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cjpais";
     repo = "Handy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GuHMK98wmqv2ryrMF243CjRGMbjZ0ykX89RJbjwaP6U=";
+    hash = "sha256-CYSvo03b7d8CeLtvSdO9cyGSdrlpDupKGHITr7E7LuI=";
   };
 
   cargoRoot = "src-tauri";
-  cargoHash = "sha256-CNHWa70nAYbdgXO62s1iaW6nBacorgEVZIgkMZx/CNs=";
+  cargoHash = "sha256-B9vl5epJc9z0yfTZHknomL5gwp3r33hvDjL2pf1Odpo=";
 
   nativeInstallInputs = [ jq ];
 
@@ -246,9 +246,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
       outputHash =
         {
-          "x86_64-linux" = "sha256-1jZBFvX9Ch3jNGPgSnOE8yNCXlHru7tcMJZ5uNZtE1g=";
-          "aarch64-linux" = "sha256-MsY2tOdBg11OMyQLRkLoVKxyrcqa0yVddfcYuIVWSxw=";
-          "aarch64-darwin" = "sha256-Fw0va7mq0F36qa15bDFVL01Q5pEprWhza78CzurLoLg=";
+          "x86_64-linux" = "sha256-bkBgSjXPPLCG2ex67jP/euEX/i4IDaK38g6YkXDDAW0=";
+          "aarch64-linux" = "sha256-D2NbqAu3kWWwVlSJ8gjjfU2+Ibej/00D422kVbokeGw=";
+          "aarch64-darwin" = "sha256-FTE7l5Cls6Hky49SKFHArPQRlRsEfDhldLP/XqeFTKM=";
         }
         .${stdenv.hostPlatform.system};
 
