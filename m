From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmspub: 0.1.4 -> 0.1.5
Date: Sun, 07 Jun 2026 21:00:28 +0000
Message-ID: <529255.patch.2944a759e2c9@nixpkgs.nixlore.dev>
In-Reply-To: <529255@nixpkgs.nixlore.dev>
References: <529255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529255/commits/2944a759e2c967d3d3b0eb1c605f6e457591af0f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.libreoffice.org/libmspub/+/refs/tags/libmspub-0.1.5/NEWS
---
 pkgs/by-name/li/libmspub/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmspub/package.nix b/pkgs/by-name/li/libmspub/package.nix
index 22f02740cd15..d657f7cd3bc6 100644
--- a/pkgs/by-name/li/libmspub/package.nix
+++ b/pkgs/by-name/li/libmspub/package.nix
@@ -12,11 +12,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmspub";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchzip {
     url = "https://dev-www.libreoffice.org/src/libmspub/libmspub-${finalAttrs.version}.tar.xz";
-    hash = "sha256-/6e9IGcTIZTlnsakOaSjTn3DsO9ZNQigdCCbMbrBTQE=";
+    hash = "sha256-1At2aFAdPeoDKcsrv1hpZ1Eig0//tc3jaRpg1qn14xI=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
+    changelog = "https://git.libreoffice.org/libmspub/+/refs/tags/libmspub-${finalAttrs.version}/NEWS";
     description = "Microsoft Publisher import library";
     homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libmspub";
     license = lib.licenses.mpl20;
