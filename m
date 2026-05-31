From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt-cacher-ng: fuse -> fuse3
Date: Sun, 31 May 2026 20:27:05 +0000
Message-ID: <526493.patch.c73983785d6b@nixpkgs.nixlore.dev>
In-Reply-To: <526493@nixpkgs.nixlore.dev>
References: <526493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526493/commits/c73983785d6ba68da483b943442848ea45debf78
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt-cacher-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apt-cacher-ng/package.nix b/pkgs/by-name/ap/apt-cacher-ng/package.nix
index c6acb16e156d..02b66e0e81ce 100644
--- a/pkgs/by-name/ap/apt-cacher-ng/package.nix
+++ b/pkgs/by-name/ap/apt-cacher-ng/package.nix
@@ -5,7 +5,7 @@
   cmake,
   doxygen,
   fetchurl,
-  fuse,
+  fuse3,
   libevent,
   xz,
   openssl,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     bzip2
-    fuse
+    fuse3
     libevent
     xz
     openssl
