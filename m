From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libguestfs: 1.56.2 -> 1.60.0
Date: Sat, 11 Jul 2026 07:19:15 +0000
Message-ID: <540652.patch.5093f34e0fd1@nixpkgs.nixlore.dev>
In-Reply-To: <540652@nixpkgs.nixlore.dev>
References: <540652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540652/commits/5093f34e0fd1cb728c15cb74c45afbfeaab6f189
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libguestfs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index 3639c982d35f..3e59a70c2212 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -45,11 +45,11 @@ assert appliance == null || lib.isDerivation appliance;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libguestfs";
-  version = "1.56.2";
+  version = "1.60.0";
 
   src = fetchurl {
     url = "https://libguestfs.org/download/${lib.versions.majorMinor finalAttrs.version}-stable/libguestfs-${finalAttrs.version}.tar.gz";
-    hash = "sha256-u0SJGnleC3khPO4sSRSVpt1ksh9ydEVZFzDX94kBaJo=";
+    hash = "sha256-dfr1Ypy3m+NYML63oNGBgC0WedN4ElTRPq1ZUcgfYQs=";
   };
 
   strictDeps = true;
