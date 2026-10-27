From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libavif: enable strictDeps
Date: Tue, 27 Oct 2026 12:50:22 +0000
Message-ID: <579644.patch.dfb6cf3ce62e@nixpkgs.nixlore.dev>
In-Reply-To: <579644@nixpkgs.nixlore.dev>
References: <579644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579644/commits/dfb6cf3ce62ef71244b36415d1187fc274a39a18
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libavif/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index 8ec16503feee..446594915076 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -89,6 +89,8 @@ stdenv.mkDerivation (finalAttrs: {
     libyuv
   ];
 
+  strictDeps = true;
+
   env.PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = gdkPixbufModuleDir;
 
   doCheck = true;
