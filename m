From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp3: add xz input for liblzma
Date: Sat, 23 Aug 2025 09:54:25 +0000
Message-ID: <436143.patch.cfb6aa781f99@nixpkgs.nixlore.dev>
In-Reply-To: <436143@nixpkgs.nixlore.dev>
References: <436143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436143/commits/cfb6aa781f99bd898421929b97fbd917b8e303db
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index c33f3c4cef0e..c0f63b9f11f5 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -33,6 +33,7 @@
   librsvg,
   libwmf,
   zlib,
+  xz,
   libzip,
   ghostscript,
   aalib,
@@ -175,6 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     librsvg
     libwmf
     zlib
+    xz
     libzip
     ghostscript
     aalib
