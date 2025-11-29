From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-gravity: 0-unstable-2024-12-29 -> 0.51.1-unstable-2026-03-19
Date: Sat, 29 Nov 2025 18:51:02 +0000
Message-ID: <466340.patch.f38bb55e6830@nixpkgs.nixlore.dev>
In-Reply-To: <466340@nixpkgs.nixlore.dev>
References: <466340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466340/commits/f38bb55e6830f166ffcc75e913a66c86554b5acb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-gravity/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-gravity/package.nix b/pkgs/by-name/st/stardust-xr-gravity/package.nix
index d45ce8f3f678..9d47ce0b161c 100644
--- a/pkgs/by-name/st/stardust-xr-gravity/package.nix
+++ b/pkgs/by-name/st/stardust-xr-gravity/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "stardust-xr-gravity";
-  version = "0-unstable-2024-12-29";
+  version = "0.51.1-unstable-2026-03-19";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "gravity";
-    rev = "eca5e835cd3abee69984ce6312610644801457a9";
-    hash = "sha256-upw0MjGccSI1B10wabKPMGrEo7ATfg4a7Hzaucbf99w=";
+    rev = "adca3464f3dc95b773c6c7b36b4c87d71b65f741";
+    hash = "sha256-dkrpW1AOdf1zllvoyjsYOchJOUfPE/dlaGVAXPvXCCg=";
   };
 
-  cargoHash = "sha256-tkWY+dLFDnyir6d0supR3Z202p5i4UewY+J66mL1x/o=";
+  cargoHash = "sha256-vV8/WtAGWDIiUOGNZcK91SJ5M6aFBEPi6/k0I1MO/bI=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
