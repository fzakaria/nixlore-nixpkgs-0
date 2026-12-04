From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/42] racket-minimal: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:42 +0000
Message-ID: <597288.patch.a92d3d0a778b@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/a92d3d0a778b0b915462b7d08562fa69c712757e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ffd7ab184e2b9c7b3277eb181efd5a7a86df413d)
---
 pkgs/by-name/ra/racket/minimal.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/racket/minimal.nix b/pkgs/by-name/ra/racket/minimal.nix
index 6b047e3e8f06..f69b7a59f454 100644
--- a/pkgs/by-name/ra/racket/minimal.nix
+++ b/pkgs/by-name/ra/racket/minimal.nix
@@ -4,7 +4,7 @@
   fetchurl,
 
   libiconvReal,
-  libz,
+  zlib,
   lz4,
   ncurses,
   openssl,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libiconvReal
-    libz
+    zlib
     lz4
     ncurses
     openssl
