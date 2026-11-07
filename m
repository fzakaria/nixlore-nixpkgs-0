From: "thtrf" <thtrf@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wails: remove auto update
Date: Sat, 07 Nov 2026 16:29:37 +0000
Message-ID: <584561.patch.31498f9f2960@nixpkgs.nixlore.dev>
In-Reply-To: <584561@nixpkgs.nixlore.dev>
References: <584561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584561/commits/31498f9f29602bb294bc985f32312365833ff240
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wails/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/wa/wails/package.nix b/pkgs/by-name/wa/wails/package.nix
index 20ce89160274..7d1417af98a8 100644
--- a/pkgs/by-name/wa/wails/package.nix
+++ b/pkgs/by-name/wa/wails/package.nix
@@ -8,7 +8,6 @@
   go,
   nodejs,
   zlib,
-  nix-update-script,
   # Linux specific dependencies
   gtk3,
   webkitgtk_4_1,
@@ -86,8 +85,6 @@ buildGoModule (finalAttrs: {
       --set CGO_LDFLAGS "-L${lib.makeLibraryPath [ zlib ]}"
   '';
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Build desktop applications using Go & Web Technologies";
     homepage = "https://wails.io";
