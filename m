From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtest86plus: 8.10 -> 9.00
Date: Thu, 15 Oct 2026 19:19:19 +0000
Message-ID: <574570.patch.abb3cc4fae4a@nixpkgs.nixlore.dev>
In-Reply-To: <574570@nixpkgs.nixlore.dev>
References: <574570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574570/commits/abb3cc4fae4ad53b0bf33f1fe836aaba835b1044
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtest86plus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memtest86plus/package.nix b/pkgs/by-name/me/memtest86plus/package.nix
index 0d94df1bc8bf..91e9537f0ea1 100644
--- a/pkgs/by-name/me/memtest86plus/package.nix
+++ b/pkgs/by-name/me/memtest86plus/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "memtest86+";
-  version = "8.10";
+  version = "9.00";
 
   src = fetchFromGitHub {
     owner = "memtest86plus";
     repo = "memtest86plus";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gRJmPrJGxb5c2fQxVBL/TFplQpmqHw98MUrWzJKpct0=";
+    hash = "sha256-+IX0QyeYwbCqy3ewMEMCFjfFA1RfEgULfr+gxSLQrFw=";
   };
 
   # Binaries are booted directly by BIOS/UEFI or bootloader
