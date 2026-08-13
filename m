From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] devilutionx: fmt -> fmt_11, unbreak
Date: Thu, 13 Aug 2026 18:42:51 +0000
Message-ID: <552375.patch.4aee89cae412@nixpkgs.nixlore.dev>
In-Reply-To: <552375@nixpkgs.nixlore.dev>
References: <552375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552375/commits/4aee89cae4121aef3b72d3754dc8bb62272fe201
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devilutionx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devilutionx/package.nix b/pkgs/by-name/de/devilutionx/package.nix
index a65c8c68011d..7f37b1261e88 100644
--- a/pkgs/by-name/de/devilutionx/package.nix
+++ b/pkgs/by-name/de/devilutionx/package.nix
@@ -13,7 +13,7 @@
   SDL_audiolib,
   simpleini,
   flac,
-  fmt,
+  fmt_11,
   libogg,
   libpng,
   libtiff,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     bzip2
     flac
-    fmt
+    fmt_11
     libogg
     libpng
     libtiff
