From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librasterlite2: adopt package under geospatial team maintenance
Date: Fri, 12 Sep 2025 07:59:11 +0000
Message-ID: <442292.patch.2364bac4955e@nixpkgs.nixlore.dev>
In-Reply-To: <442292@nixpkgs.nixlore.dev>
References: <442292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442292/commits/2364bac4955e341f54e61a4d7e6a8b98d060ef1e
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librasterlite2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librasterlite2/package.nix b/pkgs/by-name/li/librasterlite2/package.nix
index 997e5bde8232..290a22aabc55 100644
--- a/pkgs/by-name/li/librasterlite2/package.nix
+++ b/pkgs/by-name/li/librasterlite2/package.nix
@@ -91,6 +91,6 @@ stdenv.mkDerivation rec {
       mpl11
     ];
     platforms = platforms.unix;
-    maintainers = with maintainers; [ sikmir ];
+    teams = [ teams.geospatial ];
   };
 }
