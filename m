From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: remove unused libgcrypt
Date: Wed, 14 Oct 2026 12:03:12 +0000
Message-ID: <573983.patch.5dcf2fe5cf03@nixpkgs.nixlore.dev>
In-Reply-To: <573983@nixpkgs.nixlore.dev>
References: <573983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573983/commits/5dcf2fe5cf03be6456c040ab6de6ed9d0e50b9cb
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 0a468b21734e..412d2121aa49 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -28,7 +28,6 @@
   libde265,
   libepoxy,
   libffi,
-  libgcrypt,
   libgpg-error,
   libheif,
   libjpeg,
@@ -136,7 +135,6 @@ stdenv.mkDerivation {
     libde265
     libepoxy
     libffi
-    libgcrypt
     libgpg-error
     libheif
     libjpeg
