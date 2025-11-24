From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: remove phip1611 as maintainer
Date: Mon, 24 Nov 2025 10:49:08 +0000
Message-ID: <464531.patch.471a42d5f6ff@nixpkgs.nixlore.dev>
In-Reply-To: <464531@nixpkgs.nixlore.dev>
References: <464531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464531/commits/471a42d5f6ff27d30daab39a30affbcd2b5661d7
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Limine is actively and well maintained upstream, and I'm very happy I
could get that effort started in 2024. Since I'm no longer focusing on
Limine, I'm stepping back from maintaining this package.

Thanks to the upstream maintainers for their continued work. I'll
remain an active nixpkgs contributor in areas where I can provide
meaningful input.

Signed-off-by: Philipp Schuster <philipp.schuster@cyberus-technology.de>
---
 ci/OWNERS                          | 2 +-
 nixos/tests/limine/bios.nix        | 1 -
 pkgs/by-name/li/limine/package.nix | 1 -
 3 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index fae2544f3bc0..51888466bd1a 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -139,7 +139,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 /nixos/modules/system/boot/loader/systemd-boot      @JulienMalka
 
 # Limine
-/nixos/modules/system/boot/loader/limine        @lzcunt @phip1611 @programmerlexi @johnrtitor
+/nixos/modules/system/boot/loader/limine        @lzcunt @programmerlexi @johnrtitor
 /nixos/tests/limine                             @johnrtitor
 
 # Images and installer media
diff --git a/nixos/tests/limine/bios.nix b/nixos/tests/limine/bios.nix
index 5d367934b660..0dfcfd105825 100644
--- a/nixos/tests/limine/bios.nix
+++ b/nixos/tests/limine/bios.nix
@@ -3,7 +3,6 @@
   name = "bios";
   meta.maintainers = with lib.maintainers; [
     lzcunt
-    phip1611
     programmerlexi
   ];
   meta.platforms = [
diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 4ac2e7aef289..9dd5841c6298 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -114,7 +114,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       johnrtitor
       lzcunt
-      phip1611
       prince213
       programmerlexi
       surfaceflinger
