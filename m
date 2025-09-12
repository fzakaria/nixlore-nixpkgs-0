From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/55] librasterlite2: adopt package under geospatial team maintenance
Date: Fri, 12 Sep 2025 07:46:48 +0000
Message-ID: <442290.patch.57efda703c1a@nixpkgs.nixlore.dev>
In-Reply-To: <442290@nixpkgs.nixlore.dev>
References: <442290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442290/commits/57efda703c1a8112ba790538a5b63d6fda4c6414
X-GitHub-Login: marcusramberg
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
