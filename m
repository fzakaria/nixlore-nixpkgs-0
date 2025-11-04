From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] gnuplot: use gnuplot license
Date: Tue, 04 Nov 2025 14:35:31 +0000
Message-ID: <458488.patch.f36f23fed02b@nixpkgs.nixlore.dev>
In-Reply-To: <458488@nixpkgs.nixlore.dev>
References: <458488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458488/commits/f36f23fed02b1b0d28d38c1630e12cd5b76604f0
X-GitHub-Login: GwendalBeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/gnuplot/default.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index 368991fa39e2..8397e5ea71fc 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -123,15 +123,7 @@ in
     homepage = "http://www.gnuplot.info/";
     description = "Portable command-line driven graphing utility for many platforms";
     platforms = platforms.linux ++ platforms.darwin;
-    license = {
-      # Essentially a BSD license with one modification:
-      # Permission to modify the software is granted, but not the right to
-      # distribute the complete modified source code.  Modifications are to
-      # be distributed as patches to the released version.  Permission to
-      # distribute binaries produced by compiling modified sources is granted,
-      # provided you: ...
-      url = "https://sourceforge.net/p/gnuplot/gnuplot-main/ci/master/tree/Copyright";
-    };
+    license = lib.licenses.gnuplot;
     maintainers = with maintainers; [ lovek323 ];
     mainProgram = "gnuplot";
   };
