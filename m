From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxrender: enable structuredAttrs
Date: Fri, 16 Oct 2026 23:14:09 +0000
Message-ID: <575028.patch.daa53f8710d1@nixpkgs.nixlore.dev>
In-Reply-To: <575028@nixpkgs.nixlore.dev>
References: <575028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575028/commits/daa53f8710d144f556949b86fad2661ce6de8840
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxrender/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxrender/package.nix b/pkgs/by-name/li/libxrender/package.nix
index c60e5ddc6e30..13ba248c0004 100644
--- a/pkgs/by-name/li/libxrender/package.nix
+++ b/pkgs/by-name/li/libxrender/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Xlib library for the Render Extension to the X11 protocol";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxrender";
