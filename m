From: "Minegame YTB" <53137994+minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xarchiver: use xz and zstd from nixpkgs in env path instead of use it from host
Date: Sat, 29 Nov 2025 12:33:41 +0000
Message-ID: <466247.patch.d58f63bd9c2b@nixpkgs.nixlore.dev>
In-Reply-To: <466247@nixpkgs.nixlore.dev>
References: <466247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466247/commits/d58f63bd9c2baaefa1f21a529af1a22071b5e231
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa84102fcddcce500b2438d8804ba6e967f1a919)
---
 pkgs/by-name/xa/xarchiver/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xa/xarchiver/package.nix b/pkgs/by-name/xa/xarchiver/package.nix
index b4db43833006..36c7e4aeb40e 100644
--- a/pkgs/by-name/xa/xarchiver/package.nix
+++ b/pkgs/by-name/xa/xarchiver/package.nix
@@ -17,6 +17,8 @@
   bzip2,
   gzip,
   lhasa,
+  xz,
+  zstd,
   wrapGAppsHook3,
   desktopToDarwinBundle,
 }:
@@ -58,6 +60,8 @@ stdenv.mkDerivation rec {
         bzip2
         gzip
         lhasa
+        xz
+        zstd
         coreutils
       ]
     }
