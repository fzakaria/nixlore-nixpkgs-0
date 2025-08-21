From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dvdisaster: add maintainer
Date: Thu, 21 Aug 2025 21:01:26 +0000
Message-ID: <435662.patch.dbb6eaff8680@nixpkgs.nixlore.dev>
In-Reply-To: <435662@nixpkgs.nixlore.dev>
References: <435662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435662/commits/dbb6eaff8680ee84f804bd9a610894ad07673c8d
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dv/dvdisaster/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dv/dvdisaster/package.nix b/pkgs/by-name/dv/dvdisaster/package.nix
index 870c804b1d39..e68dfba2d32c 100644
--- a/pkgs/by-name/dv/dvdisaster/package.nix
+++ b/pkgs/by-name/dv/dvdisaster/package.nix
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.matteopacini ];
     mainProgram = "dvdisaster";
     # Tests are not parallelized, and take a long time to run (1-3 hours, depending on CPU)
     # Max observed time: ~4 hours on a "big-parallel" builder
