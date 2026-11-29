From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rolldown: 1.3.2 -> 1.3.4
Date: Sun, 29 Nov 2026 02:00:38 +0000
Message-ID: <594839.patch.ea769a6fd018@nixpkgs.nixlore.dev>
In-Reply-To: <594839@nixpkgs.nixlore.dev>
References: <594839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594839/commits/ea769a6fd0183fec1772b5f3cf9cf98a920a8e48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rolldown/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ro/rolldown/package.nix b/pkgs/by-name/ro/rolldown/package.nix
index c47cbc9e9cbf..08f902e34bfa 100644
--- a/pkgs/by-name/ro/rolldown/package.nix
+++ b/pkgs/by-name/ro/rolldown/package.nix
@@ -11,7 +11,7 @@
   rustc,
   cmake,
   nix-update-script,
-  version ? "1.3.2",
+  version ? "1.3.4",
 }:
 let
   pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_24; };
@@ -26,13 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rolldown";
     repo = "rolldown";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/nY2SCvD2M/gEO8v3JmQSrq60BXZV73a3ulNF1ZVygM=";
+    hash = "sha256-gJddarh3PEmi1/36BhrpWU51PR+JMHVNNQ1/C5ostVY=";
   };
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "rolldown";
     version = finalAttrs.version;
     src = finalAttrs.src;
-    hash = "sha256-w/U8xCImFFYujDx4EFzupN/xkGGok5ClPPOtrwFXXH8=";
+    hash = "sha256-yZNOvzwoh9hzzvItY5tZlhIRgQrFYMrHdt/brNeS+cU=";
   };
   pnpmDeps = fetchPnpmDeps {
     pname = "rolldown";
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     src = finalAttrs.src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-V+lepScmH44jW7lH3tR+ufEwBeapmFeNmEBmyakZscU=";
+    hash = "sha256-vNw/0af+ciVa05amV2pl9ZiAV1Coeo/PZg29rjiYqc8=";
   };
 
   # cmake is only needed for Rust build (mimalloc-sys), not for a top-level configure
