From: "Viktor Illmer" <1476338+v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megatools: remove fuse
Date: Sun, 21 Jun 2026 10:27:56 +0000
Message-ID: <533876.patch.ebb96b38a1fc@nixpkgs.nixlore.dev>
In-Reply-To: <533876@nixpkgs.nixlore.dev>
References: <533876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533876/commits/ebb96b38a1fcb4ab14a14264bc3fea88e64b4e50
X-GitHub-Login: v-ji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megatools/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/megatools/package.nix b/pkgs/by-name/me/megatools/package.nix
index 73dfbd3f6ee0..51978968ae86 100644
--- a/pkgs/by-name/me/megatools/package.nix
+++ b/pkgs/by-name/me/megatools/package.nix
@@ -11,7 +11,6 @@
   pkg-config,
   curl,
   glib,
-  fuse,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,8 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     curl
     glib
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ fuse ];
+  ];
 
   enableParallelBuilding = true;
   strictDeps = true;
