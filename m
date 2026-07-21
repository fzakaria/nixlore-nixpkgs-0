From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite-jdbc: set unix platform
Date: Tue, 21 Jul 2026 15:33:47 +0000
Message-ID: <544254.patch.13c97afca975@nixpkgs.nixlore.dev>
In-Reply-To: <544254@nixpkgs.nixlore.dev>
References: <544254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544254/commits/13c97afca975c6c4cc8655d7eb93dfcb6faba848
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlite-jdbc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlite-jdbc/package.nix b/pkgs/by-name/sq/sqlite-jdbc/package.nix
index 1204a882da5f..4a1ff93e7808 100644
--- a/pkgs/by-name/sq/sqlite-jdbc/package.nix
+++ b/pkgs/by-name/sq/sqlite-jdbc/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     description = "Library for accessing and creating SQLite database files in Java";
     license = lib.licenses.asl20;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ jraygauthier ];
   };
 }
