From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] sct: switch license to isc
Date: Wed, 27 Aug 2025 21:37:12 +0000
Message-ID: <437682.patch.1d83f10fdb18@nixpkgs.nixlore.dev>
In-Reply-To: <437682@nixpkgs.nixlore.dev>
References: <437682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437682/commits/1d83f10fdb18946d1cbd3576e2d8e3f4c299d32e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see $src/sct.c
---
 pkgs/by-name/sc/sct/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/sct/package.nix b/pkgs/by-name/sc/sct/package.nix
index 3ec751145421..4be102d0eb93 100644
--- a/pkgs/by-name/sc/sct/package.nix
+++ b/pkgs/by-name/sc/sct/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
       raskin
       somasis
     ];
-    license = licenses.publicDomain;
+    license = licenses.isc;
     platforms = with platforms; linux ++ freebsd ++ openbsd;
   };
 }
