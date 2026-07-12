From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xset: 1.2.5 -> 1.2.6
Date: Sun, 12 Jul 2026 16:29:45 +0000
Message-ID: <541096.patch.1ad21ce2a76b@nixpkgs.nixlore.dev>
In-Reply-To: <541096@nixpkgs.nixlore.dev>
References: <541096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541096/commits/1ad21ce2a76ba05eb2a786be459385f202da0c65
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lists.freedesktop.org/archives/xorg-announce/2026-July/003721.html
---
 pkgs/by-name/xs/xset/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xs/xset/package.nix b/pkgs/by-name/xs/xset/package.nix
index 0044bb6a4257..afa4d102f615 100644
--- a/pkgs/by-name/xs/xset/package.nix
+++ b/pkgs/by-name/xs/xset/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xset";
-  version = "1.2.5";
+  version = "1.2.6";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xset-${finalAttrs.version}.tar.xz";
-    hash = "sha256-n2ktVWNbOGLNY2M7EiKodoDsKDx6jo7W3WmKMUf3Xi8=";
+    hash = "sha256-Yjg3NJ6oh7wAPwHuLktrjd2cJ3T2MsbXDurRtWMGtpU=";
   };
 
   strictDeps = true;
