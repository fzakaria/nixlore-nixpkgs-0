From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] libxcb: enable structuredAttrs
Date: Tue, 20 Oct 2026 11:12:04 +0000
Message-ID: <576346.patch.b39ec1f71bb5@nixpkgs.nixlore.dev>
In-Reply-To: <576346@nixpkgs.nixlore.dev>
References: <576346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576346/commits/b39ec1f71bb5d135d7e6bbe5fcb73cebca735495
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxcb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxcb/package.nix b/pkgs/by-name/li/libxcb/package.nix
index b56bec0672e1..adc420cbcf94 100644
--- a/pkgs/by-name/li/libxcb/package.nix
+++ b/pkgs/by-name/li/libxcb/package.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_CFLAGS_COMPILE = toString [ "-Wno-incompatible-pointer-types" ];
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "C interface to the X Window System protocol";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcb";
