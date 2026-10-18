From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpkgconf: enable structuredAttrs
Date: Sun, 18 Oct 2026 12:14:14 +0000
Message-ID: <575588.patch.c2cf87f357cb@nixpkgs.nixlore.dev>
In-Reply-To: <575588@nixpkgs.nixlore.dev>
References: <575588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575588/commits/c2cf87f357cb331f5987b216c5fb1fa16abf82a1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpkgconf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
index 47244ec5517a..0e703c50334d 100644
--- a/pkgs/by-name/li/libpkgconf/package.nix
+++ b/pkgs/by-name/li/libpkgconf/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     rev-prefix = "pkgconf-";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/pkgconf/pkgconf";
     description = "Package compiler and linker metadata toolkit";
