From: "Minegame YTB" <53137994+minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xarchiver: use xz and zstd from nixpkgs in env path instead of use it from host
Date: Fri, 28 Nov 2025 16:21:45 +0000
Message-ID: <465976.patch.aa84102fcddc@nixpkgs.nixlore.dev>
In-Reply-To: <465976@nixpkgs.nixlore.dev>
References: <465976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465976/commits/aa84102fcddcce500b2438d8804ba6e967f1a919
X-GitHub-Login: minegameYTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
