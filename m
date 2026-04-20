From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] far2l: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:22 +0000
Message-ID: <511832.patch.57fd547acaa0@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/57fd547acaa0023f7398596232ad6324b7f6c0bf
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/far2l/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index ea771b7d03cd..67c6d59d73cd 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -16,7 +16,7 @@
   gzip,
   bzip2,
   gnutar,
-  p7zip,
+  _7zz,
   xz,
   withTTYX ? true,
   libx11,
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
   runtimeDeps = [
     unzip
     zip
-    p7zip
+    _7zz
     xz
     gzip
     bzip2
