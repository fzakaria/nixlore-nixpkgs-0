From: "offset---cyan" <offsetcyan@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-goblins: remove offsetcyan from maintainers
Date: Wed, 27 Aug 2025 02:07:51 +0000
Message-ID: <437362.patch.c926c344aa0d@nixpkgs.nixlore.dev>
In-Reply-To: <437362@nixpkgs.nixlore.dev>
References: <437362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437362/commits/c926c344aa0d42abb734cf8471dde2eac2cc1138
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-goblins/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guile-goblins/package.nix b/pkgs/by-name/gu/guile-goblins/package.nix
index 0238e33fe031..622cdac2001c 100644
--- a/pkgs/by-name/gu/guile-goblins/package.nix
+++ b/pkgs/by-name/gu/guile-goblins/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     description = "Spritely Goblins for Guile";
     homepage = "https://spritely.institute/goblins/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ offsetcyan ];
+    maintainers = with maintainers; [ ];
     platforms = guile.meta.platforms;
   };
 }
