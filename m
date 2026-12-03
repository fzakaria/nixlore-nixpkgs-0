From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/42] racket-minimal: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:53 +0000
Message-ID: <597089.patch.ffd7ab184e2b@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/ffd7ab184e2b9c7b3277eb181efd5a7a86df413d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
