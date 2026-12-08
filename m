From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuplot: add xiaoxiangmoe to maintainers
Date: Tue, 08 Dec 2026 18:05:03 +0000
Message-ID: <599512.patch.799db504f045@nixpkgs.nixlore.dev>
In-Reply-To: <599512@nixpkgs.nixlore.dev>
References: <599512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599512/commits/799db504f0459e0f0a68fdd7711a7b225a2a03cb
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuplot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
index 80e87532a592..0604e3295951 100644
--- a/pkgs/by-name/gn/gnuplot/package.nix
+++ b/pkgs/by-name/gn/gnuplot/package.nix
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Portable command-line driven graphing utility for many platforms";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.gnuplot;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
     mainProgram = "gnuplot";
   };
 })
