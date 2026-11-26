From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libvorbis: enable strictDeps
Date: Thu, 26 Nov 2026 21:40:23 +0000
Message-ID: <593863.patch.8c258f7c1528@nixpkgs.nixlore.dev>
In-Reply-To: <593863@nixpkgs.nixlore.dev>
References: <593863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593863/commits/8c258f7c15282ce90ba1df0f35df0599ef7a085c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvorbis/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libvorbis/package.nix b/pkgs/by-name/li/libvorbis/package.nix
index 598e6abfe296..122ccc5b2fe0 100644
--- a/pkgs/by-name/li/libvorbis/package.nix
+++ b/pkgs/by-name/li/libvorbis/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   propagatedBuildInputs = [ libogg ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   # strip -mno-ieee-fp flag from configure and configure.ac when using
