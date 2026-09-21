From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tk: set mainProgram
Date: Mon, 21 Sep 2026 17:12:37 +0000
Message-ID: <565607.patch.7382f70aa31c@nixpkgs.nixlore.dev>
In-Reply-To: <565607@nixpkgs.nixlore.dev>
References: <565607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565607/commits/7382f70aa31c47837e44551933e3bc80cad0b871
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tk/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index dae3651d64be..eab95e8e5f3a 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -100,6 +100,7 @@ tcl.mkTclDerivation {
     homepage = "https://www.tcl.tk/";
     license = lib.licenses.tcltk;
     platforms = lib.platforms.all;
+    mainProgram = "wish";
     maintainers = [ ];
   };
 }
