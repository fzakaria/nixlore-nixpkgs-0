From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.parallel-n64: 0-unstable-2026-11-11 -> 0-unstable-2026-11-20
Date: Fri, 20 Nov 2026 22:54:18 +0000
Message-ID: <591054.patch.e24805b36377@nixpkgs.nixlore.dev>
In-Reply-To: <591054@nixpkgs.nixlore.dev>
References: <591054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591054/commits/e24805b363773ce998cd8a428e9ac90232195e81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
index 77f1e397a794..87ff62891533 100644
--- a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
@@ -10,13 +10,13 @@
 }:
 mkLibretroCore {
   core = "parallel-n64";
-  version = "0-unstable-2026-11-11";
+  version = "0-unstable-2026-11-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "parallel-n64";
-    rev = "51def588f1c0ddb25caed1848d3e3ca6a4898b5f";
-    hash = "sha256-vCCRKYUd0P+9rY854UV5Dl9aidhmW1tDFKxs8ZbK1tw=";
+    rev = "31858dac789ea86069dbdba8f09d2d08c05d0d39";
+    hash = "sha256-3PXZSi82mVZfQSgj9mvd1FlSK0hJe223JNwUt+W4Hac=";
   };
 
   extraNativeBuildInputs = lib.optionals stdenv.hostPlatform.isx86 [ nasm ];
