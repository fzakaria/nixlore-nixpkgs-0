From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] igv: add rollf to maintainers
Date: Fri, 26 Sep 2025 06:34:15 +0000
Message-ID: <446252.patch.5a3404c6ded1@nixpkgs.nixlore.dev>
In-Reply-To: <446252@nixpkgs.nixlore.dev>
References: <446252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446252/commits/5a3404c6ded1a868e55ead4baf91e3ff776d136f
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igv/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ig/igv/package.nix b/pkgs/by-name/ig/igv/package.nix
index 40bb0b375c5c..f15fb382ce18 100644
--- a/pkgs/by-name/ig/igv/package.nix
+++ b/pkgs/by-name/ig/igv/package.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
     description = "Visualization tool for interactive exploration of genomic datasets";
     license = licenses.mit;
     platforms = platforms.unix;
-    maintainers = [ maintainers.mimame ];
+    maintainers = [
+      maintainers.mimame
+      maintainers.rollf
+    ];
   };
 }
