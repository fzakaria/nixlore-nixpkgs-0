From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.rayrender: fix libx11 capitalization
Date: Mon, 26 Oct 2026 09:31:35 +0000
Message-ID: <579155.patch.2e1a854cdcc9@nixpkgs.nixlore.dev>
In-Reply-To: <579155@nixpkgs.nixlore.dev>
References: <579155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579155/commits/2e1a854cdcc9f88eb89a9aa8078dbcbc03f61d55
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7c2e770203a9..772fc6a8f777 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1763,7 +1763,7 @@ let
     ];
     ravetools = [ pkgs.fftw ];
     rawrr = [ pkgs.mono ];
-    rayrender = [ pkgs.libX11 ];
+    rayrender = [ pkgs.libx11 ];
     rbedrock = [ pkgs.zlib ];
     rcdd = [ pkgs.gmp ];
     redux = [ pkgs.hiredis ];
