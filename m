From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vfox: 1.0.13 -> 1.1.0
Date: Sat, 14 Nov 2026 10:04:28 +0000
Message-ID: <588053.patch.13bc5dcd68d0@nixpkgs.nixlore.dev>
In-Reply-To: <588053@nixpkgs.nixlore.dev>
References: <588053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588053/commits/13bc5dcd68d031c2b681709daf8c9bc7b0c0da4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vf/vfox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vf/vfox/package.nix b/pkgs/by-name/vf/vfox/package.nix
index e917841e265d..1b43b200a9e1 100644
--- a/pkgs/by-name/vf/vfox/package.nix
+++ b/pkgs/by-name/vf/vfox/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "vfox";
-  version = "1.0.13";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "version-fox";
     repo = "vfox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l/haSdbM2uQ+wYrnkvVNxiqMVBg1ZF9mKX80I40acAY=";
+    hash = "sha256-j7MprO2ko3dLbWrgEbaiVnpKBP5fjEBZD5uD30mFPCc=";
   };
 
   vendorHash = "sha256-494nqL6KiUk4VeKlG9YHFpgACgaYC3SR1I1EViD71Jw=";
