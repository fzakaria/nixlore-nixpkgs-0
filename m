From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnuplot: add myself as a maintainer
Date: Thu, 05 Feb 2026 16:51:24 +0000
Message-ID: <487343.patch.6eddcaa5bd20@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/6eddcaa5bd20f35ebb5578a829bb4746f5ef4a99
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuplot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
index 8c215a88c03f..63b3699dd5c6 100644
--- a/pkgs/by-name/gn/gnuplot/package.nix
+++ b/pkgs/by-name/gn/gnuplot/package.nix
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Portable command-line driven graphing utility for many platforms";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.gnuplot;
-    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    maintainers = with lib.maintainers; [ xiaoxiangmoe wentasah ];
     mainProgram = "gnuplot";
   };
 })
