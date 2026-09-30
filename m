From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tk: add fgaz to maintainers
Date: Wed, 30 Sep 2026 10:21:29 +0000
Message-ID: <568569.patch.b5901c187c2d@nixpkgs.nixlore.dev>
In-Reply-To: <568569@nixpkgs.nixlore.dev>
References: <568569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568569/commits/b5901c187c2d34be4ad02ac81a169e17f6e6b286
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been maintaining it for a while, let's reflect that
---
 pkgs/development/libraries/tk/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index 27429f06f83f..629921825950 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -101,6 +101,6 @@ tcl.mkTclDerivation {
     license = lib.licenses.tcltk;
     platforms = lib.platforms.all;
     mainProgram = "wish";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ fgaz ];
   };
 }
