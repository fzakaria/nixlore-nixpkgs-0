From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pce-fast: 0-unstable-2026-08-28 -> 0-unstable-2026-09-18
Date: Tue, 22 Sep 2026 02:16:01 +0000
Message-ID: <565701.patch.eaee4c74af16@nixpkgs.nixlore.dev>
In-Reply-To: <565701@nixpkgs.nixlore.dev>
References: <565701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565701/commits/eaee4c74af1600d5bc8550aa7d6b161797a4f7ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
index 60e2912b3038..2308db9dfd84 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce-fast";
-  version = "0-unstable-2026-08-28";
+  version = "0-unstable-2026-09-18";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pce-fast-libretro";
-    rev = "2f623abd033257b969370b73d9da982dcb0c3fdd";
-    hash = "sha256-rGtmnfOh2IZBYS69/xtiwqNegtYV0GcKI3VB3cQ/r74=";
+    rev = "076a24e1b10f76f3a7a8e849d25fab89f81ce1e9";
+    hash = "sha256-fWXnh++ZM7+DglB1+X4LBpWek4+PEUmxCG7BAsTE9zQ=";
   };
 
   makefile = "Makefile";
