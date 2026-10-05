From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-gravity: 0.51.1 -> 0.52.0
Date: Mon, 05 Oct 2026 19:16:45 +0000
Message-ID: <570594.patch.d89b5232f400@nixpkgs.nixlore.dev>
In-Reply-To: <570594@nixpkgs.nixlore.dev>
References: <570594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570594/commits/d89b5232f40040033de959e93af007cfec9d7ace
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-gravity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-gravity/package.nix b/pkgs/by-name/st/stardust-xr-gravity/package.nix
index 9b99e839ca6c..36e7be4b28c4 100644
--- a/pkgs/by-name/st/stardust-xr-gravity/package.nix
+++ b/pkgs/by-name/st/stardust-xr-gravity/package.nix
@@ -7,19 +7,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-gravity";
-  version = "0.51.1";
+  version = "0.52.0";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "gravity";
     tag = finalAttrs.version;
-    hash = "sha256-upw0MjGccSI1B10wabKPMGrEo7ATfg4a7Hzaucbf99w=";
+    hash = "sha256-+AJZILI157bo2otxm3Plftgk4AsGZiajvOcKmzJxFy8=";
   };
 
   __structuredAttrs = true;
   strictDeps = true;
 
-  cargoHash = "sha256-tkWY+dLFDnyir6d0supR3Z202p5i4UewY+J66mL1x/o=";
+  cargoHash = "sha256-ykhRbPOftWVo2jN22cwMppSnxFus7ac1uKZBm5cFRpQ=";
 
   passthru.updateScript = nix-update-script { };
 
