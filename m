From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] jimtcl: fix homepage
Date: Fri, 25 Sep 2026 22:33:58 +0000
Message-ID: <566991.patch.747ee7c3c412@nixpkgs.nixlore.dev>
In-Reply-To: <566991@nixpkgs.nixlore.dev>
References: <566991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566991/commits/747ee7c3c412376496e5cec5be424ad6a65a033e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jimtcl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ji/jimtcl/package.nix b/pkgs/by-name/ji/jimtcl/package.nix
index e551e07e3308..bb64472872f6 100644
--- a/pkgs/by-name/ji/jimtcl/package.nix
+++ b/pkgs/by-name/ji/jimtcl/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Open source small-footprint implementation of the Tcl programming language";
-    homepage = "http://jim.tcl.tk/";
+    homepage = "https://msteveb.github.io/jimtcl/";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
     mainProgram = "jimsh";
