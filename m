From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.parallel-n64: 0-unstable-2026-11-20 -> 0-unstable-2026-12-01
Date: Tue, 01 Dec 2026 06:28:33 +0000
Message-ID: <595964.patch.d5ca16773a95@nixpkgs.nixlore.dev>
In-Reply-To: <595964@nixpkgs.nixlore.dev>
References: <595964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595964/commits/d5ca16773a95015f46f719eeed641b01568fbffb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
index 87ff62891533..347dfd0bb73c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
@@ -10,13 +10,13 @@
 }:
 mkLibretroCore {
   core = "parallel-n64";
-  version = "0-unstable-2026-11-20";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "parallel-n64";
-    rev = "31858dac789ea86069dbdba8f09d2d08c05d0d39";
-    hash = "sha256-3PXZSi82mVZfQSgj9mvd1FlSK0hJe223JNwUt+W4Hac=";
+    rev = "20a758a54a8db23fa4f2012be84964cc63cbcd6d";
+    hash = "sha256-fiYKuIghP8dNgx6h01zQvpC1pEAHOuXTVbt9NaUnTz4=";
   };
 
   extraNativeBuildInputs = lib.optionals stdenv.hostPlatform.isx86 [ nasm ];
