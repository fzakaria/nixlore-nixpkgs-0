From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] vips: fix meta.changelog
Date: Sun, 29 Nov 2026 16:23:45 +0000
Message-ID: <595108.patch.2955064fe391@nixpkgs.nixlore.dev>
In-Reply-To: <595108@nixpkgs.nixlore.dev>
References: <595108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595108/commits/2955064fe391dcbc7e709eeb05726c84773b4c21
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vips/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 42d0b68b89a6..454157084dde 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -166,7 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/libvips/libvips/blob/${finalAttrs.src.rev}/ChangeLog";
+    changelog = "https://github.com/libvips/libvips/blob/${finalAttrs.src.tag}/ChangeLog";
     homepage = "https://www.libvips.org/";
     description = "Image processing system for large images";
     license = lib.licenses.lgpl2Plus;
