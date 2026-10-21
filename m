From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] stardust-xr-gravity: 0.51.1 -> 0.52.0
Date: Wed, 21 Oct 2026 20:51:47 +0000
Message-ID: <577010.patch.c94fda2c97bd@nixpkgs.nixlore.dev>
In-Reply-To: <577010@nixpkgs.nixlore.dev>
References: <577010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577010/commits/c94fda2c97bd33394e010a61056589882a880e5a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-gravity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-gravity/package.nix b/pkgs/by-name/st/stardust-xr-gravity/package.nix
index d0874a8b1de4..63eadbb0f989 100644
--- a/pkgs/by-name/st/stardust-xr-gravity/package.nix
+++ b/pkgs/by-name/st/stardust-xr-gravity/package.nix
@@ -7,18 +7,18 @@
 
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
 
-  cargoHash = "sha256-tkWY+dLFDnyir6d0supR3Z202p5i4UewY+J66mL1x/o=";
+  cargoHash = "sha256-ykhRbPOftWVo2jN22cwMppSnxFus7ac1uKZBm5cFRpQ=";
 
   passthru.updateScript = nix-update-script { };
 
