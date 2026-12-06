From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] igir: libz -> zlib
Date: Sun, 06 Dec 2026 01:23:42 +0000
Message-ID: <598159.patch.9a3225c5a2f7@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/9a3225c5a2f711d8d8e8fe2b86be87d7b8146f0a
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4de54eccc2926e930c3687ff95277a4c83d666e)
---
 pkgs/by-name/ig/igir/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
index 3a1cbce88f6f..38bcb30ca519 100644
--- a/pkgs/by-name/ig/igir/package.nix
+++ b/pkgs/by-name/ig/igir/package.nix
@@ -10,7 +10,7 @@
 
   libusb1,
   libuv,
-  libz,
+  zlib,
   lz4,
   sdl2-compat,
   systemdLibs,
@@ -40,7 +40,7 @@ buildNpmPackage rec {
     (lib.getLib stdenv.cc.cc)
     libusb1
     libuv
-    libz
+    zlib
     lz4
     sdl2-compat
     systemdLibs
