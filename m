From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcl: set mainProgram
Date: Mon, 21 Sep 2026 17:12:36 +0000
Message-ID: <565607.patch.e102e2a10bd0@nixpkgs.nixlore.dev>
In-Reply-To: <565607@nixpkgs.nixlore.dev>
References: <565607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565607/commits/e102e2a10bd06d1930e834c5ecad10314f615d3e
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index f5d3e863361d..2a224f3fb30f 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -200,6 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.tcl.tk/";
     license = lib.licenses.tcltk;
     platforms = lib.platforms.all;
+    mainProgram = "tclsh";
     maintainers = with lib.maintainers; [ agbrooks ];
   };
 
